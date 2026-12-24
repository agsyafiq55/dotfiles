# dotfiles

My settings for the tools I use.

- `kitty/` has the settings and colours for the kitty terminal.
- `herdr/` has the settings and colours for herdr, which runs several coding agents side by side.
- `zsh/` has the prompt theme for Oh My Zsh.

My Claude Code setup and themes are in [bepis-stack](https://github.com/agsyafiq55/bepis-stack).

The colours are paper grey or black with one red accent. Green and yellow are for programs that show success or warnings.

## Set up

On Debian or Ubuntu, install git first with `sudo apt install git`. Then on macOS, Debian or Ubuntu, run:

```sh
git clone https://github.com/agsyafiq55/dotfiles.git ~/Projects/dotfiles
~/Projects/dotfiles/install.sh
```

The script installs kitty, herdr, lazygit and Oh My Zsh if they are missing, links the settings into place and sets the `bepis` theme in `~/.zshrc`. On macOS it also installs Homebrew if needed. Files it would replace are renamed to end in `.backup-` and the date.

It is safe to run again, for example after a failed step or when this repo gets a new file. The settings are links to this folder, so `git pull` updates them, and moving the folder means running the script again.

On other Linux systems, install git, curl, zsh, kitty and lazygit yourself first.

The light and dark colours need kitty 0.38 or newer. Ubuntu 24.04 and Debian 12 have an older kitty and no lazygit package, so the script warns you there and carries on.

Restart kitty. In herdr, press `Ctrl+B`, then `Shift+R` to load the settings. Both have light and dark colours. Kitty follows your desktop, and herdr follows kitty.

## Sakura tree

When herdr is running, kitty draws a sakura tree behind the text in the bottom left corner. It sits at the bottom of herdr's sidebar. The tree is a simpler, still version of the one on my website.

`kitty/sakura.py` picks light or dark colours to match kitty, and changes them with the time of day:

- 6:00 to 10:00 is morning.
- 10:00 to 17:00 is day.
- 17:00 to 20:00 is evening.
- 20:00 to 6:00 is night.

To remove the tree, delete the `watcher` and `window_logo` lines from `kitty/kitty.conf`.

## Herdr shortcuts I added

Press `Ctrl+B` first, then:

- `Alt+G` opens lazygit in a pop-up. You need lazygit installed.
- `Alt+T` opens a spare terminal in a pop-up. Type `exit` to close it.
- `Alt+1` to `Alt+9` jumps to that agent in the sidebar.
