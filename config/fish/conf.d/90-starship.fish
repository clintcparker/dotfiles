# Warp draws its own prompt.
if status is-interactive; and command -q starship; and test "$TERM_PROGRAM" != WarpTerminal
    starship init fish | source
end
