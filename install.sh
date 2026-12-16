#!/bin/bash
# Set up a machine from this repo. Usage: install.sh laptop|desktop|server
set -euo pipefail

role="${1:-}"
case "$role" in
    laptop|desktop) tags=(-t mac -t "$role") ;;
    server)         tags=(-t server) ;;
    *) echo "Usage: $0 laptop|desktop|server" >&2; exit 2 ;;
esac

if [ "$role" = server ]; then
    sudo apt-get update
    sudo apt-get install -y git fish rcm starship
else
    xcode-select -p >/dev/null 2>&1 || { xcode-select --install; echo "Run this again once the Command Line Tools are installed."; exit 1; }
    if [ ! -x /opt/homebrew/bin/brew ]; then
        NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    fi
    eval "$(/opt/homebrew/bin/brew shellenv)"
    brew install fish rcm
fi

if [ ! -d "$HOME/.dotfiles" ]; then
    git clone https://github.com/clintcparker/dotfiles.git "$HOME/.dotfiles"
    git -C "$HOME/.dotfiles" remote set-url --push origin git@github.com:clintcparker/dotfiles.git
fi

# Only the first run needs tags: rcup links an rcrc that remembers them.
rcup -v "${tags[@]}"

fish_path="$(command -v fish)"
grep -qx "$fish_path" /etc/shells || echo "$fish_path" | sudo tee -a /etc/shells >/dev/null

if [ "$role" = server ]; then
    echo "Done. To make fish the login shell: chsh -s $fish_path"
else
    [ "$(dscl . -read "/Users/$USER" UserShell | awk '{print $2}')" = "$fish_path" ] || chsh -s "$fish_path"
    fish "$HOME/.dotfiles/macos.fish"
    echo "Done. Sign in to the App Store, then run: brew bundle --global"
fi
