# dotfiles

My settings for the tools I use.

- `kitty/` has the settings and colours for the kitty terminal.

My Claude Code setup and themes are in [bepis-stack](https://github.com/agsyafiq55/bepis-stack).

The colours are paper grey or black with one red accent. Green and yellow are for programs that show success or warnings.

## Set up

Clone the repo into `~/Projects/dotfiles`. Back up your own kitty files first, because these commands replace files that have the same name.

```sh
mkdir -p ~/.config/kitty
ln -sf ~/Projects/dotfiles/kitty/*.conf ~/.config/kitty/
```

Restart kitty. It switches between light and dark with your desktop.
