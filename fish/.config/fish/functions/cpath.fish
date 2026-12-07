function cpath --description "Copy absolute path of a file to the clipboard"
    realpath $argv[1] | tr -d '\n' | /mnt/c/Windows/System32/clip.exe
end
