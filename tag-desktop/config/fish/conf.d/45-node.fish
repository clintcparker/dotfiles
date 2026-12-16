# nvm is a bash tool, so run it through bass (a fisher plugin).
if test -f ~/.nvm/nvm.sh; and functions -q bass
    function nvm
        bass source ~/.nvm/nvm.sh --no-use ';' nvm $argv
    end
    nvm use default --silent 2>/dev/null; or true
end

# Claude Code needs this node on PATH.
if test -d ~/.nvm/versions/node/v22.16.0/bin
    fish_add_path ~/.nvm/versions/node/v22.16.0/bin
end
