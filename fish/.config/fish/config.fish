if status is-interactive
    # Abbreviations (ported from zsh; expand in place when you press space)
    abbr -a clip clip.exe
    abbr -a winopen explorer.exe
    abbr -a ga git add
    abbr -a gc git commit
    abbr -a gp git push
end

fish_add_path /mnt/c/Users/Joshu/Obsidian/obsidian-config/bin

zoxide init fish --cmd cd | source

# Auto-start the main tmux session (see ~/.local/bin/tmux-start)
if status is-interactive; and not set -q TMUX
    tmux-start
end


# Added by Antigravity CLI installer
set -gx PATH "/home/josh/.local/bin" $PATH
