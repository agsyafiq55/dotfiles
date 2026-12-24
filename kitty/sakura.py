# Shows a sakura tree in kitty windows that run herdr, coloured for the time of day.
import os
from datetime import datetime

from kitty.boss import get_boss
from kitty.fast_data_types import add_timer

shown = {}


def time_of_day(hour):
    if 6 <= hour < 10:
        return "morning"
    if 10 <= hour < 17:
        return "day"
    if 17 <= hour < 20:
        return "evening"
    return "night"


def runs_herdr(window):
    for process in window.child.foreground_processes:
        command = process["cmdline"]
        if command and os.path.basename(command[0]) == "herdr":
            return True
    return False


def update(window):
    picture = ""
    if runs_herdr(window):
        mode = "dark" if window.is_dark else "light"
        picture = f"sakura-{time_of_day(datetime.now().hour)}-{mode}.png"
    if shown.get(window.id, "") != picture:
        window.set_logo(picture)
        shown[window.id] = picture
        # Windows out of focus don't redraw by themselves.
        window.refresh()


def update_all(timer_id):
    for window in get_boss().all_windows:
        update(window)


def on_load(boss, data):
    add_timer(update_all, 60, True)


# Starting or leaving herdr changes the title, so the tree doesn't wait for the timer.
def on_title_change(boss, window, data):
    update(window)


def on_color_scheme_preference_change(boss, window, data):
    update(window)


def on_close(boss, window, data):
    shown.pop(window.id, None)
