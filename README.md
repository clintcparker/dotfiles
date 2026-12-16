# dotfiles

## Fresh install
```sh
curl -fsSLO https://raw.githubusercontent.com/clintcparker/dotfiles/main/install.sh
bash install.sh laptop    # or desktop, or server
```

## How it is organized
One repo, split by machine type with [rcm](https://github.com/thoughtbot/rcm) tags.

| Set | Used by | What belongs there |
|---|---|---|
| top level | every machine | fish basics, prompt, shared git settings, `CLAUDE.md` |
| `tag-mac` | both Macs | Homebrew, dotnet, asdf, Finicky, Rex, `Brewfile.common` |
| `tag-laptop` | laptop | slim `Brewfile`, minimal Hammerspoon |
| `tag-desktop` | desktop | full `Brewfile`, Hammerspoon Spoons, Bunches, scripts |
| `tag-server` | Linux server | server-only fish settings |

- Each machine's `~/.rcrc` names its tags, so after the first install plain `rcup` is enough.
- Add a file to the narrowest set that fits, then run `rcup`.
- `~/.gitconfig` is a local file that includes `~/.gitconfig.shared`. Tools can write to it freely.
- fish settings live in `conf.d`, one file per tool.
- `~/.claude/CLAUDE.md` is linked from here. Machine-specific or private rules go in
  `~/.claude/CLAUDE.local.md`, which stays local.
- This repo is public. Keep out SSH config, private addresses, tokens and files that apps rewrite.

## Some of what is managed here
- [Homebrew](https://brew.sh/) 
- [Ruby Gems](https://rubygems.org/)
- [asdf](https://asdf-vm.com/)
- [Fish shell](https://fishshell.com/)
- [Hammerspoon](https://www.hammerspoon.org/)
- [git config](https://git-scm.com/docs/git-config/)

Acknowledgments
- https://github.com/ucomesdag/litra-glow
- https://github.com/todbot/hidapitester
- https://github.com/newelldev/macos-terminal-solarized
