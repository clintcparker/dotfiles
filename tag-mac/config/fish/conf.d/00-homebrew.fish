# First, so later `command -q` checks can find Homebrew tools.
if test -x /opt/homebrew/bin/brew
    /opt/homebrew/bin/brew shellenv | source
end
