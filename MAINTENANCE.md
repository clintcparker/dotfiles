# Brewfile maintenance ritual

The Brewfiles in this repo are the documented truth of what's on each Mac.
`tag-mac/Brewfile.common` covers both; `tag-laptop/Brewfile` and
`tag-desktop/Brewfile` add what only that machine has. `~/.Brewfile` is the
machine's own file and loads the common one. Keep it true with two habits — each under
2 minutes, or you won't do them.

## 1. When you install something
Right after `brew install X` (or `--cask`, or `mas install`):
1. Add one line to the matching section of the common file, or of this
   machine's file if only it needs the package, with a comment
   saying what it's *for* (your reason, not the upstream blurb).
2. `git -C ~/.dotfiles commit -am "brewfile: add X"`

When you uninstall something, delete its line the same way.

## 2. Monthly-ish drift check
```fish
brew bundle check --global --no-upgrade --verbose   # is anything in the file missing from disk?
brew bundle dump --file=/tmp/bf --force; and begin
  # anything on disk missing from the file?
  for t in brew cask mas vscode
    comm -13 (cat ~/.Brewfile ~/.Brewfile.common | grep "^$t " | sed 's/,.*//' | sort | psub) \
             (grep "^$t " /tmp/bf   | sed 's/,.*//' | sort | psub)
  end
end
```
Anything the second command prints is installed but undocumented — give it a
line and a comment (or uninstall it).

## Fresh machine
```sh
./install.sh laptop    # or desktop, or server
```
Then sign in to the App Store and run `brew bundle --global`.
