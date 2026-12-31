function palette
    set -l names \
        black red green yellow blue magenta cyan white \
        brblack brred brgreen bryellow brblue brmagenta brcyan brwhite

    for i in (seq 0 15)
        set -l name $names[(math $i + 1)]
        printf "%2d %-10s %s███%s\n" $i $name (set_color $name) (set_color normal)
    end
end
