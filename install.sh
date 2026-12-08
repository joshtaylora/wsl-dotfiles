#!/usr/bin/env bash
# Link every package into $HOME with stow. Safe to re-run.
# Anything in the way is moved to ~/.dotfile-backups/<timestamp>/, never deleted.
set -euo pipefail

DOTFILES="$(cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" && pwd)"
BACKUP="$HOME/.dotfile-backups/$(date +%Y%m%d-%H%M%S)"
PACKAGES=(bin claude fish git nvim tmux wezterm zsh)
# Linked as whole directories, so files that apps add there land in the repo.
WHOLE_DIRS=(.config/fish .config/nvim .config/wezterm)

command -v stow >/dev/null || { echo "stow missing: sudo apt install stow" >&2; exit 1; }

clear_path() {  # make room at $HOME/$1 for the repo file $2
  local dst="$HOME/$1" src="$2" link
  if [ -L "$dst" ]; then
    link="$(readlink "$dst")"
    # Absolute links into the repo are ours, but stow refuses to adopt them.
    case "$link" in "$DOTFILES"/*) rm "$dst"; return ;; esac
  fi
  [ -e "$dst" ] || [ -L "$dst" ] || return 0
  [ "$(readlink -f "$dst")" = "$src" ] && return 0
  mkdir -p "$BACKUP/$(dirname "$1")"
  mv "$dst" "$BACKUP/$1"
  echo "backed up ~/$1 -> $BACKUP/$1"
}

mkdir -p "$HOME/.config" "$HOME/.local/bin" "$HOME/.claude/skills"
for pkg in "${PACKAGES[@]}"; do
  for d in "${WHOLE_DIRS[@]}"; do
    if [ -d "$DOTFILES/$pkg/$d" ]; then clear_path "$d" "$DOTFILES/$pkg/$d"; fi
  done
  while IFS= read -r -d '' f; do
    clear_path "${f#"$DOTFILES/$pkg/"}" "$f"
  done < <(find "$DOTFILES/$pkg" -type f -print0)
done

# No --restow: stow 2.3.1 spews bogus "BUG" warnings over the /mnt/c links in $HOME.
stow --dir="$DOTFILES" --target="$HOME" "${PACKAGES[@]}"
echo "linked: ${PACKAGES[*]}"
