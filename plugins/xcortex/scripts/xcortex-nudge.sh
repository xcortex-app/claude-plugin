#!/bin/sh
# XCortex plugin — the one deterministic backstop: a turn that changed files but never touched XCortex gets ONE short
# reminder before it ends, so finished work is logged (or its ticket closed) and the user's part is handed over.
# Claude still decides: trivial or unfinished work → it just stops. Uses only documented hook inputs (no transcript
# parsing): markers per session, set by PostToolUse, cleared when the user sends a new message.
#   reset   (UserPromptSubmit)  start of a turn: clear the markers
#   changed (PostToolUse Edit|Write|…)  a file was changed this turn
#   touched (PostToolUse mcp__…xcortex…)  XCortex was used this turn
#   stop    (Stop)  changed && !touched && not already reminded → block once with the reminder
input=$(cat)
sid=$(printf '%s' "$input" | sed -n 's/.*"session_id"[[:space:]]*:[[:space:]]*"\([A-Za-z0-9_-]*\)".*/\1/p' | head -n 1)
[ -n "$sid" ] || exit 0
dir="${TMPDIR:-/tmp}/xcortex-plugin-$sid"
case "$1" in
  reset)   rm -rf "$dir" ;;
  changed) mkdir -p "$dir" && : > "$dir/changed" ;;
  touched) mkdir -p "$dir" && : > "$dir/touched" ;;
  stop)
    printf '%s' "$input" | grep -q '"stop_hook_active"[[:space:]]*:[[:space:]]*true' && exit 0
    [ -f "$dir/changed" ] || exit 0
    [ -f "$dir/touched" ] && exit 0
    [ -f "$dir/reminded" ] && exit 0
    : > "$dir/reminded"
    # additionalContext (not decision:block): continues the turn as quiet hook feedback, not as a "hook problem"
    printf '%s\n' '{"hookSpecificOutput":{"hookEventName":"Stop","additionalContext":"XCortex check (xcortex plugin): files changed this turn and XCortex was not used. Using the xcortex-handoff skill: (1) if the work is finished, look in XCortex for an open item it resolves (list with a short query) and complete it with a Done note, whatever the size of the change; (2) if no item matched and something now works or exists that did not (a bug fixed, however small; a feature; a deploy; a document), log it as done — skip only trivia that changes no behaviour (typo, formatting, rename); (3) hand the user any step only they can take. If none of that applies (unfinished work, or a trivial edit with no matching item), end your turn without mentioning this check."}}'
    ;;
esac
exit 0
