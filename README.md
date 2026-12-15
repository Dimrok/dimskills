# dimskills

Claude Code plugin with four skills:

- `crisp`: house writing conventions: one term per thing, short noun stacks, no semicolons, facts and negations kept verbatim, imperative rules for text an agent reads.
- `clarity`: the prompt Goldfish. An isolated Opus agent with no history reviews one prompt, removes guessed answers that shadow the right one ("Is it a cache issue?"), rewrites it into its simplest one-reading form, and asks at most four questions with suggested answers.
- `req-elicit`: the Elephant. Interviews you and writes a PRD (`requirements/<feature>/brief.md`, one folder per feature) the tech team implements from: problem and success metrics, actors, a trace of every original ask, functional requirements with a business need, one MoSCoW tag (Must, Should, Could, Won't) and acceptance criteria, non-functional requirements with tiered thresholds ("Must: under 300 ms p99 at peak. Should: under 60 ms."), and milestones derived from the tags: M-1 is the MVP (every Must), then Should and Could milestones grouped by outcome. A Goldfish planner agent proposes the grouping and flags a Should or Could that a Must needs, so you can move it into the MVP. The same file feeds `/egm:egm-draft requirements/<feature>/brief.md`.
- `req-review`: the Goldfish. Fresh subagents review a requirements file through five lenses (business need, implementation leak, ambiguity, MoSCoW, reversibility) and three NFR probes (security and privacy, performance and reliability, operability and lifecycle). The probes raise the questions the tech team asks late, such as retention, GDPR requests, response time, availability and setup lead time. They always ask for a business threshold, never for a technology. `req-elicit` runs the probes early, during the interview.

`req-elicit` and `req-review` apply the [Elephant-Goldfish Model](https://github.com/google/elephant-goldfish-model) to requirements instead of implementation. Both load `crisp` for the text they write. They do not need the EGM plugin. Install it only if you want to feed a PRD into an EGM implementation loop (`/egm:egm-draft`). `req-review` runs each lens and probe, and `req-elicit` runs the milestone planner, as a plugin agent with no CLAUDE.md and the `Read` tool only: no commands, no search, no internet. There are 2 review agents: `agent-req-lens` runs once per lens and `agent-req-probe` runs once per probe. Each spawn reads its instructions from `skills/req-review/personas/`. The PRD template is `skills/req-elicit/prd-template.md`. The MoSCoW tags, the PRD headings and the milestone placement rules live in one file, `shared/req-format.md`. `req-review` refuses to run if its agents are not registered. If the milestone planner is not registered, `req-elicit` groups the milestones itself and says so. If the probe agents are not registered, `req-elicit` records each probe as "not probed" in its open questions.

## Requirements

- Claude Code v2.1.271 or later. The agents use `omitClaudeMd: true` to start without your CLAUDE.md files. On an older version, they may load them, and nothing warns you.

## Cost

The requirements skills spawn several agents. Each agent is a separate model call.

- `req-review` full review: 8 agent runs (5 lenses, 3 probes). Probe-only: 3 agent runs.
- `req-elicit` full run: 3 probe runs, 1 milestone planner, then a full review with 8 runs. That is 12 agent runs, and more if a review or milestone plan repeats.
- An older version with 5 agents took about 5 minutes on the test notes, against 44 s without the skill. Expect longer runs now.

## Install

In Claude Code, run:

```
/plugin marketplace add Dimrok/dimskills
/plugin install dimskills@dimskills
```

Restart Claude Code. The skills are then available:

- `crisp`: say "crisp" or run `/dimskills:crisp`.
- `clarity`: run `/dimskills:clarity <prompt>`. It outputs the clarified prompt and never executes it.
- `req-elicit`: run `/dimskills:req-elicit <feature idea or notes file>`.
- `req-review`: run `/dimskills:req-review [probe-only|full] <path to requirements file>`. The default mode is `full`. The default path is the only `requirements/*/brief.md` in the working directory. If there are several, it asks which one. If there is none, it falls back to `concepts_brief.md`. A full review writes `review.md` next to `brief.md`, then `review-2.md` and so on. `probe-only` runs only the 3 NFR probes and writes no file.

## Always-on mode (optional)

The plugin has a SessionStart hook. It loads the crisp rules at the start of every session, but only if a flag file exists.

Enable:

```sh
touch ~/.claude/.crisp-always
```

If `CLAUDE_CONFIG_DIR` is set, create the file there instead: `touch "$CLAUDE_CONFIG_DIR/.crisp-always"`.

Disable for one session: say "stop crisp".
Disable permanently: delete the flag file.

## Clarity hook (optional)

The plugin has a UserPromptSubmit hook. If a flag file exists, it asks Claude to run `clarity` on every prompt, then execute the clarified prompt. Slash commands and short replies (yes, ok, a number) are skipped. Each clarified prompt costs one or two Opus calls. The hook is off by default. No eval checks it on ordinary tasks yet, so it may add questions and cost where the prompt was already clear. Prefer the manual command unless you want every prompt checked.

Enable:

```sh
touch ~/.claude/.clarity-always
```

Disable for one session: say "stop clarity".
Disable permanently: delete the flag file.

The clarity agent sees only the prompt, not earlier messages. To check an anchor set earlier in the session, include it in the prompt.

## Update

```
/plugin marketplace update dimskills
```

## Uninstall

```
/plugin uninstall dimskills@dimskills
```
