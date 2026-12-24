# dotfiles

My settings for the tools I use.

- `kitty/` has the settings and colours for the kitty terminal.
- `herdr/` has the settings and colours for herdr, which runs several coding agents side by side.
- `zsh/` has the prompt theme for Oh My Zsh.

My Claude Code setup and themes are in [bepis-stack](https://github.com/agsyafiq55/bepis-stack).

The colours are paper grey or black with one red accent. Green and yellow are for programs that show success or warnings.

## Set up

Clone the repo into `~/Projects/dotfiles`. Install Oh My Zsh first. Back up your own kitty and herdr files, because these commands replace files that have the same name.

```sh
mkdir -p ~/.config/kitty ~/.config/herdr
ln -sf ~/Projects/dotfiles/kitty/* ~/.config/kitty/
ln -sf ~/Projects/dotfiles/herdr/config.toml ~/.config/herdr/
ln -sf ~/Projects/dotfiles/zsh/bepis.zsh-theme ~/.oh-my-zsh/custom/themes/
```

In `~/.zshrc`, set `ZSH_THEME="bepis"`.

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
