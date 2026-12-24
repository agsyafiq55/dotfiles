# dotfiles

My terminal setup for macOS and Linux: paper grey or true black, one red accent and a sakura tree.

![herdr in dark mode, with three coding agents in the sidebar above a sakura tree](screenshots/herdr-dark.png)

<details>
<summary><b>See light mode</b></summary>

![The same window in light mode](screenshots/herdr-light.png)

</details>

## What's inside

| Folder | Sets up | What it is |
| --- | --- | --- |
| `kitty/` | [kitty](https://sw.kovidgoyal.net/kitty/) | The terminal, with its colours and the sakura tree |
| `herdr/` | [herdr](https://herdr.dev) | Runs several coding agents side by side |
| `zsh/` | [Oh My Zsh](https://ohmyz.sh) | The `bepis` prompt theme |
| `kde/` | [KDE Plasma](https://kde.org/plasma-desktop/) | Light and dark colour schemes, [turned on by hand](#kde-colours) |
| `chrome/` | [Chrome](https://www.google.com/chrome/) | Light and dark themes, [added by hand](#chrome-theme) |

My Claude Code setup is in [bepis-stack](https://github.com/agsyafiq55/bepis-stack).

## Install

1. **On Debian or Ubuntu, install git.**

   ```sh
   sudo apt install git
   ```

2. **Download and run the installer.**

   ```sh
   git clone https://github.com/agsyafiq55/dotfiles.git ~/Projects/dotfiles
   ~/Projects/dotfiles/install.sh
   ```

3. **Restart kitty.** If herdr is already open, press `Ctrl+B`, then `Shift+R`.

The installer adds any missing tools, links these settings into place and backs up the files it replaces. You can run it again at any time.

<details>
<summary><b>What the installer changes</b></summary>

- Installs kitty, herdr, lazygit and Oh My Zsh if they are missing. On macOS it also installs Homebrew if needed.
- Links the settings to this folder. If you move the folder, run the installer again.
- Sets `ZSH_THEME="bepis"` in `~/.zshrc`.
- Keeps your old files, with `.backup-` and the date added to their names.

</details>

<details>
<summary><b>Ubuntu 24.04, Debian 12 and other Linux systems</b></summary>

- **Ubuntu 24.04 and Debian 12:** the packaged kitty is too old for the light and dark colours, which need 0.38 or newer. There is no lazygit package either. The installer warns you and carries on.
- **Linux without `apt`:** install git, curl, zsh, kitty and lazygit yourself first, then run the installer.

</details>

## Update

```sh
git -C ~/Projects/dotfiles pull
```

If the update adds new files, run `install.sh` again.

## Shortcuts

In herdr, press `Ctrl+B`, let go, then press:

| Keys | What happens |
| --- | --- |
| `Alt+G` | Opens lazygit in a pop-up |
| `Alt+T` | Opens a spare terminal in a pop-up. Type `exit` to close it |
| `Alt+1` to `Alt+9` | Jumps to that agent in the sidebar |

![lazygit open in a pop-up over herdr](screenshots/lazygit.png)

## Prompt

<picture>
  <source media="(prefers-color-scheme: light)" srcset="screenshots/prompt-light.png">
  <img src="screenshots/prompt-dark.png" alt="The prompt shows the folder, the git branch, a star for uncommitted changes and a red error code">
</picture>

- `main` is the git branch.
- `*` means you have uncommitted changes.
- A red number is the error code of the last command, shown only if it failed.

## Sakura tree

The tree appears in the corner while herdr is running, and changes colour through the day.

<picture>
  <source media="(prefers-color-scheme: light)" srcset="screenshots/trees-light.png">
  <img src="screenshots/trees-dark.png" alt="The sakura tree in its morning, day, evening and night colours">
</picture>

| Morning | Day | Evening | Night |
| --- | --- | --- | --- |
| 6:00 to 10:00 | 10:00 to 17:00 | 17:00 to 20:00 | 20:00 to 6:00 |

To remove it, delete the `watcher` and `window_logo` lines from `kitty/kitty.conf`.

## Chrome theme

Chrome doesn't let the installer add themes, so do this once on each computer:

1. Open `chrome://extensions` and turn on **Developer mode**.
2. Click **Load unpacked** and choose `chrome/bepis-dark` or `chrome/bepis-light`.

The theme doesn't follow your desktop's light or dark setting. To switch, load the other folder.

To remove it, open `chrome://settings/appearance` and reset the theme.

## KDE colours

The installer adds the colour schemes and dock markers but doesn't turn them on.

1. If you've set your own accent colour, remove it so the theme's red shows:

   ```sh
   kwriteconfig6 --file kdeglobals --group General --key AccentColor --delete
   ```

2. Turn on dark or light:

   ```sh
   plasma-apply-colorscheme BepisDark
   plasma-apply-colorscheme BepisLight
   ```

3. Set the dark wallpaper, a pagoda under a red moon, drawn in tiny characters:

   ```sh
   plasma-apply-wallpaperimage ~/Projects/dotfiles/kde/wallpapers/pagoda-dark.png
   ```

4. Make open apps easier to spot in the dock:

   ```sh
   plasma-apply-desktoptheme bepis-plasma
   ```

   | Line | App |
   | --- | --- |
   | Red | Active |
   | White, or black in light mode | Open |
   | Grey | Minimised |
   | Yellow | Wants your attention |

## Colours

In kitty and herdr, light and dark follow your desktop setting. In herdr's sidebar, the colours show what each agent is doing:

| Colour | Agent |
| --- | --- |
| Red | Blocked, needs you |
| Yellow | Working |
| Green | Done |
| Grey | Idle |
