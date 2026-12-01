# dimskills

Claude Code plugin with one skill, `crisp`: writing rules for short, unambiguous, action-first replies.

## Install

In Claude Code, run:

```
/plugin marketplace add Dimrok/dimskills
/plugin install dimskills@dimskills
```

Restart Claude Code. The `crisp` skill is then available. Say "crisp" or run `/dimskills:crisp` to use it.

## Always-on mode (optional)

The plugin has a SessionStart hook. It loads the crisp rules at the start of every session, but only if a flag file exists.

Enable:

```sh
touch ~/.claude/.crisp-always
```

If `CLAUDE_CONFIG_DIR` is set, create the file there instead: `touch "$CLAUDE_CONFIG_DIR/.crisp-always"`.

Disable for one session: say "stop crisp".
Disable permanently: delete the flag file.

## Update

```
/plugin marketplace update dimskills
```

## Uninstall

```
/plugin uninstall dimskills@dimskills
```
