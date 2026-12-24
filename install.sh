#!/usr/bin/env bash
# Must run on macOS's built-in bash 3.2.
set -uo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
stamp="$(date +%Y-%m-%d-%H%M%S)"
failed=""

say() { printf '  %-8s %s\n' "$1" "$2"; }
fail() { say failed "$1"; failed="$failed\n  - $1"; }
has() { command -v "$1" >/dev/null 2>&1; }

# Usage: install_tool <name> <command that installs it...>
install_tool() {
  local name="$1"
  shift
  if has "$name"; then
    say ok "$name"
  elif "$@"; then
    say added "$name"
  else
    fail "install $name"
  fi
}

install_homebrew() {
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  local brew
  for brew in /opt/homebrew/bin/brew /usr/local/bin/brew; do
    [ -x "$brew" ] || continue
    eval "$("$brew" shellenv)"
    echo "eval \"\$($brew shellenv)\"" >> "$HOME/.zprofile"
    return 0
  done
  return 1
}

install_herdr() { curl -fsSL https://herdr.dev/install.sh | sh; }

install_oh_my_zsh() {
  curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh |
    ZSH="$HOME/.oh-my-zsh" ZDOTDIR="$HOME" sh -s -- --unattended --keep-zshrc
}

link() {
  local src="$1" dest="$2"
  if [ "$src" -ef "$dest" ]; then
    say ok "$dest"
    return
  fi
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    mv "$dest" "$dest.backup-$stamp" || { fail "back up $dest"; return; }
    say "backup" "$dest.backup-$stamp"
  fi
  if mkdir -p "$(dirname "$dest")" && ln -s "$src" "$dest"; then
    say linked "$dest"
  else
    fail "link $dest"
  fi
}

update_zshrc() {
  local rc="$HOME/.zshrc" new
  new="$(mktemp)" || return 1
  touch "$rc" || return 1

  if grep -q '^ZSH_THEME=' "$rc"; then
    sed 's/^ZSH_THEME=.*/ZSH_THEME="bepis"/' "$rc" > "$new"
  else
    { echo 'ZSH_THEME="bepis"'; cat "$rc"; } > "$new"
  fi
  if ! grep -q '^[^#]*oh-my-zsh\.sh' "$rc"; then
    printf '\nexport ZSH="$HOME/.oh-my-zsh"\nsource "$ZSH/oh-my-zsh.sh"\n' >> "$new"
  fi
  if [ -x "$HOME/.local/bin/herdr" ] && ! grep -q '^[^#]*\.local/bin' "$rc"; then
    printf '\nexport PATH="$HOME/.local/bin:$PATH"\n' >> "$new"
  fi

  if cmp -s "$rc" "$new"; then
    say ok "$rc"
  else
    # Write through cat so a symlinked .zshrc stays a symlink.
    cp "$rc" "$rc.backup-$stamp" && cat "$new" > "$rc" || return 1
    say updated "$rc (old copy: $rc.backup-$stamp)"
  fi
  rm -f "$new"
}

echo "Tools"
PATH="$PATH:$HOME/.local/bin"
case "$(uname -s)" in
  Darwin)
    install_tool brew install_homebrew
    install_tool kitty brew install --cask kitty
    install_tool lazygit brew install lazygit
    install_tool herdr brew install herdr
    ;;
  Linux)
    if has apt-get; then
      if ! { has curl && has zsh && has kitty && has lazygit; }; then
        sudo apt-get update || fail "update the apt package list"
      fi
      for tool in curl zsh kitty lazygit; do
        install_tool "$tool" sudo apt-get install -y "$tool"
      done
    else
      for tool in curl zsh kitty lazygit; do
        has "$tool" && say ok "$tool" || fail "install $tool (no apt here, so install it yourself)"
      done
    fi
    install_tool herdr install_herdr
    ;;
  *)
    echo "This script supports macOS and Linux only." >&2
    exit 1
    ;;
esac

if [ -f "$HOME/.oh-my-zsh/oh-my-zsh.sh" ]; then
  say ok "Oh My Zsh"
elif install_oh_my_zsh; then
  say added "Oh My Zsh"
else
  fail "install Oh My Zsh"
fi

echo
echo "Settings"
for file in "$repo"/kitty/*; do
  # Python may leave a __pycache__ folder here.
  [ -f "$file" ] && link "$file" "$HOME/.config/kitty/$(basename "$file")"
done
link "$repo/herdr/config.toml" "$HOME/.config/herdr/config.toml"

if [ -f "$HOME/.oh-my-zsh/oh-my-zsh.sh" ]; then
  link "$repo/zsh/bepis.zsh-theme" "$HOME/.oh-my-zsh/custom/themes/bepis.zsh-theme"
  update_zshrc || fail "update ~/.zshrc"
fi

echo
if [ -n "$failed" ]; then
  printf 'These steps failed:%b\nFix them, then run this script again.\n' "$failed"
  exit 1
fi
echo "Done. Restart kitty to see the changes."
case "${SHELL:-}" in
  */zsh) ;;
  *) echo "Your default shell isn't zsh. To switch, run: chsh -s $(command -v zsh)" ;;
esac
