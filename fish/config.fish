if test -f /usr/share/cachyos-fish-config/cachyos-config.fish
    source /usr/share/cachyos-fish-config/cachyos-config.fish
end

function fastfetch --wraps fastfetch
    if test (count $argv) -ne 0; or not isatty stdout
        command fastfetch $argv
        return
    end

    if test "$TERM" != xterm-kitty
        command fastfetch --logo none
        return
    end

    set -l logos ~/.config/fastfetch/logos-alineados/*.png
    set -l candidates
    for logo in $logos
        if test "$logo" != "$__fastfetch_last_logo"
            set -a candidates "$logo"
        end
    end
    if test (count $candidates) -eq 0
        set candidates $logos
    end
    if test (count $candidates) -eq 0
        command fastfetch --logo none
        return
    end

    set -g __fastfetch_last_logo (random choice $candidates)
    command fastfetch --logo "$__fastfetch_last_logo" --logo-type kitty --pipe false
end

# Usa el mismo logo aleatorio que al ejecutar fastfetch manualmente.
function fish_greeting
    fastfetch
end
