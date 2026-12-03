#!/bin/sh
# UserPromptSubmit hook: asks Claude to run the clarity skill on each prompt when
# $CLAUDE_CONFIG_DIR/.clarity-always exists (default ~/.claude).
# A hook cannot spawn a subagent, so it injects an instruction. Never blocks: always exits 0.
dir="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
flag="$dir/.clarity-always"
[ -f "$flag" ] || exit 0
cat <<EOF
CLARITY HOOK ACTIVE. Before you act on the user's prompt, run the clarity skill (/dimskills:clarity) in hook mode on that prompt, verbatim.
Skip clarity and act normally when one of these holds:
- The prompt is a slash command.
- The prompt asks to clarify a prompt. The clarity skill then runs in manual mode.
- The prompt is a short reply: a confirmation (yes, ok, go, do it), a number, or an answer to a question you asked.
- The user said "stop clarity" in this session.
Delete $flag to disable the hook permanently.
EOF
exit 0
