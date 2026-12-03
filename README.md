# dimskills

Claude Code plugin with three skills:

- `crisp`: writing rules for short, unambiguous, action-first replies.
- `req-elicit`: the Elephant. Interviews you until each functional requirement states a business need and has one MoSCoW tag (Must, Should, Could, Won't). Writes `concepts_brief.md` for `/egm:egm-draft`.
- `req-review`: the Goldfish. Fresh subagents review a requirements file through five lenses: business need, implementation leak, ambiguity, MoSCoW, reversibility.

`req-elicit` and `req-review` apply the [Elephant-Goldfish Model](https://github.com/google/elephant-goldfish-model) to requirements instead of implementation. Both load `crisp` for the text they write. They do not need the EGM plugin. Install it only if you want to feed `concepts_brief.md` into an EGM implementation loop (`/egm:egm-draft`). `req-review` runs each lens as a plugin agent (`agents/agent-req-*.md`) with no CLAUDE.md and the `Read` tool only: no commands, no search, no internet. It refuses to run if those agents are not registered.

## Install

In Claude Code, run:

```
/plugin marketplace add Dimrok/dimskills
/plugin install dimskills@dimskills
```

Restart Claude Code. The skills are then available:

- `crisp`: say "crisp" or run `/dimskills:crisp`.
- `req-elicit`: run `/dimskills:req-elicit <feature idea or notes file>`.
- `req-review`: run `/dimskills:req-review <path to requirements file>`. The default is `concepts_brief.md`.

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
