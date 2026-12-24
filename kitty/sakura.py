# Shows the sakura picture that fits the time of day in every kitty window.
from datetime import datetime

from kitty.boss import get_boss
from kitty.fast_data_types import add_timer

shown = {}


def picture(hour):
    if 6 <= hour < 10:
        return "sakura-morning.png"
    if 10 <= hour < 17:
        return "sakura-day.png"
    if 17 <= hour < 20:
        return "sakura-evening.png"
    return "sakura-night.png"


def show(window):
    path = picture(datetime.now().hour)
    if shown.get(window.id) != path:
        window.set_logo(path)
        shown[window.id] = path
        window.refresh()


def show_all(timer_id):
    for window in get_boss().all_windows:
        show(window)


def on_load(boss, data):
    add_timer(show_all, 60, True)


# Kitty calls this when a window opens, so new windows don't wait for the timer.
def on_resize(boss, window, data):
    show(window)


def on_close(boss, window, data):
    shown.pop(window.id, None)
