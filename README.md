# dotfiles

My settings for the tools I use.

- `kitty/` has the settings and colours for the kitty terminal.
- `claude/themes/` has the colour themes for Claude Code.

The colours are paper grey or black with one red accent. Green and yellow appear only for success, warnings and added lines.

## Set up

Clone the repo into `~/Projects/dotfiles`. Back up your own kitty files first, because these commands replace files that have the same name.

```sh
mkdir -p ~/.config/kitty ~/.claude/themes
ln -sf ~/Projects/dotfiles/kitty/*.conf ~/.config/kitty/
ln -sf ~/Projects/dotfiles/claude/themes/*.json ~/.claude/themes/
```

Restart kitty and Claude Code. In Claude Code, type `/theme` and pick "Bepis dark" or "Bepis light".

To make code in Claude Code's diffs plain text, add this to `~/.claude/settings.json`:

```json
"env": { "CLAUDE_CODE_SYNTAX_HIGHLIGHT": "false" }
```

Kitty switches between light and dark with your desktop. Claude Code does not switch these themes, so pick the other one by hand.
