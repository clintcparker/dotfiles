# Trunk (Rust WASM bundler). Rustup comes second so it wins on PATH.
for dir in ~/.asdf/installs/rust/1.77.0/bin ~/.cargo/bin
    test -d $dir; and fish_add_path $dir
end
