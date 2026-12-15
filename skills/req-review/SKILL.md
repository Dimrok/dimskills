---
name: req-review
description: Goldfish side of the Elephant-Goldfish Model (EGM) applied to requirements. Spawns fresh subagents with no conversation history to review a requirements document or PRD (usually requirements/<feature>/brief.md) through five lenses - business need, implementation leak, ambiguity, MoSCoW consistency, reversibility - and three NFR probes that raise the open business questions on security, privacy and GDPR, performance, availability, setup lead time and support. Writes a findings report. Use when the user wants to review, audit, sanity-check, or Goldfish a requirements list, a PRD, user stories, or a MoSCoW backlog before it goes to the tech team, design or an EGM loop, when the user asks which non-functional questions are still open, and when req-elicit reaches its probe or review step.
---

# req-review: the requirements Goldfish

A Goldfish has no memory. It reads the requirements document as a new team member would, with none of the conversation that produced it. That gap is the point: a requirement that only makes sense with the chat context fails the implementer the same way. The Elephant (the `req-elicit` skill or the user) holds the context and decides what to do with each finding.

## Arguments

The arguments are `[probe-only|full] [path]`:

- If the first word is `probe-only` or `full`, it sets the mode, and the rest is the path. Otherwise the whole argument is the path, and the mode is `full`.
- If no path is given, look for `requirements/*/brief.md` in the working directory. If exactly one exists, use it. If several exist, list them, ask the user which one to review, and stop. If none exists, use `concepts_brief.md`, the name of older PRDs. If that file does not exist either, ask the user for the path and stop.
- If the user asks in words ("only the NFR questions", "just the probes"), use `probe-only`.

Examples: `full /work/requirements/refund-approval/brief.md`, `probe-only /work/requirements/refund-approval/brief.md`, `specs/prd.md`.

## Input

The expected format is the PRD that `req-elicit` writes. `${CLAUDE_PLUGIN_ROOT}/shared/req-format.md` defines its headings and tags. Other formats are allowed. Review them as they are, and report a format finding if requirements cannot be told apart.

## Lenses and probes

Each lens and each probe has a persona file in `personas/`, next to this file. A lens finds defects in what the document says. A probe finds the quality questions the document does not answer yet.

| Lens | File | Question it asks |
| :--- | :--- | :--- |
| Business need | `personas/business-need.md` | Does each requirement trace to a stated business outcome for a named beneficiary? |
| Implementation leak | `personas/implementation-leak.md` | Does any requirement say how to build it? |
| Ambiguity | `personas/ambiguity.md` | Would two implementers build different things from it? |
| MoSCoW | `personas/moscow.md` | Does each requirement have exactly one tag, and do the tags narrow scope coherently? |
| Reversibility | `personas/reversibility.md` | If this requirement ships and later proves wrong, how hard is it to undo? |

| Probe | File | Categories it asks about |
| :--- | :--- | :--- |
| Security and privacy | `personas/nfr-security-privacy.md` | Access, sensitive actions, audit trail, personal data, retention, GDPR requests, residency, third parties |
| Performance and reliability | `personas/nfr-performance-reliability.md` | Response time, data freshness, volume, peak load, deadlines, availability, data loss tolerance, recovery time |
| Operability and lifecycle | `personas/nfr-operability-lifecycle.md` | Setup lead time, change lead time, support, failure notice, migration, rollout, compatibility, languages, accessibility, cost |

The probes share `personas/_nfr.md`. A probe question never asks for a technical answer. It asks for a business threshold with a MoSCoW tag, such as "Must: answer within 300 ms for 99 % of clicks at peak. Should: within 60 ms."

## Modes

The first argument sets the mode (see "Arguments").

- **`full`** (default): run the five lenses and the three probes. Write the report.
- **`probe-only`**: `req-elicit` uses it during its interview. Run the three probes only. Skip Step 4. In Step 5, return the merged questions only. Write no file.

## Workflow

Before Step 1, load the `crisp` skill (`/dimskills:crisp`). If it is not registered, read `../crisp/SKILL.md` relative to this file. Apply its rules to the report and to every chat reply. Never pass the crisp rules to the lens or probe agents: they get only the prompt in Step 2.

### Step 1: Check that Goldfish isolation is possible

Each lens and each probe runs as a spawn of one of two registered plugin agents:

- `dimskills:agent-req-lens`, once per lens: `business-need`, `implementation-leak`, `ambiguity`, `moscow`, `reversibility`.
- `dimskills:agent-req-probe`, once per probe: `security-privacy`, `performance-reliability`, `operability-lifecycle`.

Their definitions in the plugin's `agents/` folder enforce the isolation: fresh context, no CLAUDE.md (`omitClaudeMd: true`), and the `Read` tool only. An agent cannot run commands, write files, search the codebase or use the internet.

If the subagent tool (Claude Code: `Agent`) or any agent type the mode needs is missing, stop. Tell the user that a review without these agents is not a Goldfish review, and that the dimskills plugin must be installed and Claude Code restarted. Never fall back to a general-purpose subagent, because it has every tool. Never review the document yourself in place of the agents.

### Step 2: Spawn the agents in parallel

Spawn every agent the mode needs in the same turn, so they run in parallel. Full review: eight spawns, five lenses and three probes. Probe only: the three probes. Resolve the absolute path of the target document first. Send each spawn this prompt, with the placeholders filled in, and nothing else:

```
Lens: <lens name>. Review this requirements document: <absolute path to the document>.
```

For a probe, write `Probe: <probe name>.` in place of `Lens: <lens name>.`. Spawn the `implementation-leak` lens with the model set to `haiku`. Every other spawn uses the agent's own model.

Never add a summary of the conversation, the user's intent, or your own opinion to the prompt. Any context you add breaks the isolation.

### Step 3: Merge the findings

1. Collect every report. If an agent fails or returns nothing, mark its lens or probe "not run". Name it in the report summary and in chat. Never fill the gap yourself.
2. Merge findings that point at the same requirement and the same defect. Keep the highest severity, and list every lens that raised it. Copy the Quote of each finding word for word. If merged findings quote different text, keep the shortest quote that still shows the defect. If a lens finding has no Quote, keep the finding and write "none returned" in its Quote line. Never write a quote yourself.
3. Drop findings that ask for implementation detail. A requirements review must never push "how" into the document.
4. Sort: Blocker, then Major, then Nit. Within a severity, sort by requirement ID.
5. Merge probe questions that ask for the same threshold. Keep the highest severity. Keep at most 10 questions, Blockers first. List the rest by category in one line.
6. Keep candidate tiers in the report and in chat only. Never write a candidate threshold into the requirements document. Only the user's answer becomes a threshold.

### Step 4: Write the report

Write the report next to the reviewed document. If the document is named `brief.md`, name the report `review.md`. Otherwise name it `<document name without .md>_review.md`, for example `prd_review.md` for `specs/prd.md`. If that file exists, add `-2` before `.md`, or the next unused number: `review-2.md`, `review-3.md`. Never overwrite an earlier report: the user may still be working from it. Use this template:

```markdown
# Requirements review: <document name>

* **Reviewed file:** <path>
* **Date:** <YYYY-MM-DD>
* **Lenses:** business need, implementation leak, ambiguity, MoSCoW, reversibility
* **Probes:** security and privacy, performance and reliability, operability and lifecycle

## Summary

<Counts per severity. One sentence on the main risk. The lenses or probes marked "not run", if any.>

## Findings

### 1. [Blocker] FR-3: <short defect title>

- **Lenses:** <lens names>
- **Quote:** "<the lens's Quote, word for word>"
- **Problem:** <what is wrong>
- **Suggested fix:** <a rewrite of the requirement, its need or its tag. Never an implementation.>

## NFR questions for the user

### Q1. [Blocker] Retention: NFR-3, FR-2

- **Probe:** security and privacy
- **Trigger:** <quoted text>
- **Question:** <business question>
- **Answer shape:** <form of a good answer, with placeholders>
- **Candidate tiers:** <optional typical values. Not requirements until the user confirms.>

<Write "No open NFR question." if the probes found none.>

## Reversibility (internal)

| ID | Score | Why | Reversal depends on |
| :--- | :--- | :--- | :--- |
| FR-2 | 3 - Irreversible | ... | partners, comms |

<List only requirements where reversibility is relevant. Write "No requirement has a relevant reversibility cost." if the lens found none.>
```

The reversibility table is internal to the review. It tells the Elephant and the user where a wrong requirement is costly, so those requirements get more scrutiny now. Never copy the scores into the requirements document.

### Step 5: Report in chat

Reply with:

1. The path of the report.
2. The counts per severity.
3. The Blockers, one line each: ID, defect, suggested fix.
4. The NFR questions tagged Blocker, one line each: category, question.
5. The requirements scored Irreversible, one line each.
6. The lenses or probes marked "not run", if any.

In probe-only mode, reply with the merged questions only, in the format of the "NFR questions for the user" section.

Then hand control back. If `req-elicit` called you, it resolves the findings with the user. Otherwise, ask the user which findings to apply. Never edit the requirements document yourself unless the user asks.
