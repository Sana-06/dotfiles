function fastfetch
    if test (count $argv) -gt 0
        command fastfetch $argv
        return
    end

    set -l small ~/.config/fastfetch/abacord-small.txt
    set -l compact ~/.config/fastfetch/compact.jsonc

    if test "$COLUMNS" -ge 130; and test "$LINES" -ge 36

        command fastfetch

    else if test "$COLUMNS" -ge 100; and test "$LINES" -ge 36

        command fastfetch --logo $small --logo-type file-raw

    else if test "$COLUMNS" -ge 65

        command fastfetch -c $compact --logo $small --logo-type file-raw --logo-position left

    else

        command fastfetch -c $compact --logo $small --logo-type file-raw --logo-position top

    end
end
