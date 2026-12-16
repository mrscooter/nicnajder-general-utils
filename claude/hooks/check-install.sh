#!/usr/bin/env bash
# SessionStart hook of the ncn plugin: check that the shared Claude config from this checkout is
# installed (install.sh --check). Silent when it is; otherwise warns the user and tells Claude.
set -uo pipefail

HERE=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)
ROOT=$(dirname "$(dirname "$HERE")")
only=
fix="$ROOT/install.sh claude"
# Nothing in ~/.claude links into this checkout: the plugin was installed alone (install.sh
# --plugin-only), so the rules, status line and key bindings are not expected.
if [[ -z $(find "$HOME/.claude" -maxdepth 1 -type l -lname "$ROOT/*" 2>/dev/null) ]]; then
    only=--plugin-only
    fix="$ROOT/claude/install.sh --plugin-only"
fi
out=$("$HERE/../install.sh" --check $only 2>&1) && exit 0

msg="Shared Claude config is not fully installed:
$out
Fix: $fix"
json() { local s=${1//\\/\\\\}; s=${s//\"/\\\"}; s=${s//$'\n'/\\n}; s=${s//$'\t'/\\t}; printf '"%s"' "$s"; }
printf '{"systemMessage": %s, "hookSpecificOutput": {"hookEventName": "SessionStart", "additionalContext": %s}}\n' \
    "$(json "$msg")" "$(json "$msg
Some of your instructions or skills may be missing. Tell the user before anything else.")"
