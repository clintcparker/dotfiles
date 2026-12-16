if test -d ~/.bun
    set -gx BUN_INSTALL "$HOME/.bun"
    contains $BUN_INSTALL/bin $PATH; or set -gx --prepend PATH $BUN_INSTALL/bin
end
