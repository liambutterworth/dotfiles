function launcher
    set selected (
        awk -F= '
            /^Name=/ { if (name == "") name=$2 }
            /^Exec=/ {
                gsub(/ %[a-zA-Z]/, "", $2)
                if (name != "") { print name "\t" $2; name="" }
            }
            FNR==1 { name="" }
        ' /usr/share/applications/*.desktop ~/.local/share/applications/*.desktop 2>/dev/null \
        | sort -u \
        | sk --delimiter='\t' --with-nth=1 --nth=1
    )


    if test -n "$selected"
        set cmd (string split \t $selected)[2]
        hyprctl dispatch "hl.dsp.exec_cmd('$cmd')"
    end
end
