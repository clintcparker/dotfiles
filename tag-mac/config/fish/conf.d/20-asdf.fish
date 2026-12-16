if command -q asdf
    set -l shims "$HOME/.asdf/shims"
    test -n "$ASDF_DATA_DIR"; and set shims "$ASDF_DATA_DIR/shims"
    # Not fish_add_path: it can change the order of items in PATH.
    contains $shims $PATH; or set -gx --prepend PATH $shims
end
