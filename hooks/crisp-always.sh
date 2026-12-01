#!/bin/sh
# SessionStart hook: injects the crisp rules when $CLAUDE_CONFIG_DIR/.crisp-always exists (default ~/.claude).
# Never blocks session start: always exits 0.
dir="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
flag="$dir/.crisp-always"
skill="${CLAUDE_PLUGIN_ROOT}/skills/crisp/SKILL.md"
[ -f "$flag" ] && [ -f "$skill" ] || exit 0
printf 'CRISP MODE ACTIVE (always-on). The rules below apply to every response. "stop crisp" disables it for this session. Delete %s to disable always-on permanently.\n' "$flag"
# Drop the YAML frontmatter (line 1 through the closing ---).
sed '1,/^---$/d' "$skill"
exit 0
