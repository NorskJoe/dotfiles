#!/usr/bin/env bash
# Claude Code hook: report this session's state to WezTerm.
# Usage: wezterm-state.sh working|waiting|done
#
# Sets the per-pane user var "agent_state" to "<state>:<epoch>" via OSC 1337
# SetUserVar. WezTerm (config/wezterm/wezterm.lua) renders it in tab titles and
# the right status. Silent no-op outside a terminal or when /dev/tty is unreachable.

state=${1:-}
[ -n "$state" ] || exit 0

cat >/dev/null 2>&1   # drain the hook JSON on stdin so Claude Code never sees a broken pipe

payload=$(printf '%s:%s' "$state" "$(date +%s)" | base64 | tr -d '\n')
{ printf '\033]1337;SetUserVar=agent_state=%s\007' "$payload" > /dev/tty; } 2>/dev/null
exit 0
