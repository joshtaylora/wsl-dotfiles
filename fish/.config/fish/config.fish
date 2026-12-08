# PATH lives here, not in fish_variables (which is machine-local and gitignored).
fish_add_path -g /mnt/c/Users/Joshu/Obsidian/obsidian-config/bin ~/.local/share/bob/nvim-bin
fish_add_path -g -m ~/.local/bin

set -gx EDITOR nvim
set -gx VISUAL nvim

if status is-interactive
    # Abbreviations (ported from zsh; expand in place when you press space)
    abbr -a clip clip.exe
    abbr -a winopen explorer.exe
    abbr -a ga git add
    abbr -a gc git commit
    abbr -a gp git push
end

type -q zoxide; and zoxide init fish --cmd cd | source

# Auto-start the main tmux session (see ~/.local/bin/tmux-start)
if status is-interactive; and not set -q TMUX
    tmux-start
end
