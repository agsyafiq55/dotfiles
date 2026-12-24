# dotfiles

My settings for the tools I use.

- `kitty/` has the settings and colours for the kitty terminal.
- `herdr/` has the settings and colours for herdr, which runs several coding agents side by side.

My Claude Code setup and themes are in [bepis-stack](https://github.com/agsyafiq55/bepis-stack).

The colours are paper grey or black with one red accent. Green and yellow are for programs that show success or warnings.

## Set up

Clone the repo into `~/Projects/dotfiles`. Back up your own kitty and herdr files first, because these commands replace files that have the same name.

```sh
mkdir -p ~/.config/kitty ~/.config/herdr
ln -sf ~/Projects/dotfiles/kitty/*.conf ~/.config/kitty/
ln -sf ~/Projects/dotfiles/herdr/* ~/.config/herdr/
```

Restart kitty. In herdr, press `Ctrl+B`, then `Shift+R` to load the settings. Both have light and dark colours. Kitty follows your desktop, and herdr follows kitty.

## Herdr shortcuts I added

Press `Ctrl+B` first, then:

- `Alt+G` opens lazygit in a pop-up. You need lazygit installed.
- `Alt+T` opens a spare terminal in a pop-up. Type `exit` to close it.
- `Alt+S` shows a sakura tree. Press any key to close it.
- `Alt+1` to `Alt+9` jumps to that agent in the sidebar.
