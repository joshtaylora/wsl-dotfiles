# Dotfiles (WSL)

Each top-level folder is a GNU Stow package mirroring `$HOME`
(`tmux/.tmux.conf` -> `~/.tmux.conf`). The files here are the real ones;
`$HOME` only holds symlinks, so editing a config edits this repo.

## New machine

    sudo apt install stow git tmux fish zoxide
    git clone git@github.com:joshtaylora/wsl-dotfiles.git ~/dotfiles
    ~/dotfiles/install.sh

Neovim comes from [bob](https://github.com/MordechaiHadad/bob), tmux plugins
from [tpm](https://github.com/tmux-plugins/tpm) (`prefix + I`).

## Daily use

    dots status
    dots sync "what changed"
    dots link

## Adding a config

Move it into a package, add the package to `PACKAGES` in `install.sh` if it is
new, then run `dots link`.

After deleting or renaming a file here, remove its leftover symlink in `$HOME`.

Don't run `stow */` or `stow -D */` by hand: the first links folders that aren't
packages, and the second unlinks every config at once.
