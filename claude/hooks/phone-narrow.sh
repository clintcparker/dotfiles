#!/bin/sh
# SessionStart hook: when the pane is phone-narrow, ask Claude for short answers.
# Prints nothing and exits 0 on any problem, so it never blocks a session.
# Width comes from Rex (the hook has no tty), then a tty, then $COLUMNS.

limit=${CLAUDE_NARROW_COLUMNS:-60}
cols=""

if [ -n "$REX_BLOCK" ]; then
    rex=$(command -v rex 2>/dev/null || true)
    [ -z "$rex" ] && [ -x "$HOME/.local/bin/rex" ] && rex="$HOME/.local/bin/rex"
    if [ -n "$rex" ]; then
        cols=$("$rex" --timeout 2s block call -b "$REX_BLOCK" size 2>/dev/null \
            | sed -n 's/^{"columns":\([0-9][0-9]*\),.*/\1/p')
    fi
fi
if [ -z "$cols" ] && (: </dev/tty) 2>/dev/null; then
    cols=$(stty size </dev/tty 2>/dev/null | cut -d' ' -f2)
fi
[ -z "$cols" ] && cols=${COLUMNS:-}

case "$cols" in ''|*[!0-9]*) exit 0 ;; esac
[ "$cols" -gt 0 ] && [ "$cols" -lt "$limit" ] || exit 0

msg="This pane is phone-narrow ($cols columns). Keep answers to a few short lines. Lead with the answer or next step. Offer detail instead of sending it. Avoid tables and wide code blocks."
printf '{"hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"%s"}}\n' "$msg"
exit 0
