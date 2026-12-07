# Dotfile Repo and GNU Stow Use and Setup

## Initial Setup

1. Install GNU Stow via `sudo apt install stow`
2. Setup directory structure `mkdir -p ~/dotfiles`

```
~/dotfiles/
|-- fish/
|-- nvim/
  -- .config/
    -- nvim/
      -- init.lua
```

1. Run Stow commands by linking config packages
