---
name: req-review
description: Goldfish side of the Elephant-Goldfish Model (EGM) applied to requirements. Spawns fresh subagents with no conversation history to review a functional requirements document (usually concepts_brief.md) through five lenses - business need, implementation leak, ambiguity, MoSCoW consistency, reversibility - and writes a findings report. Use whenever the user wants to review, audit, sanity-check, or Goldfish a requirements list, a PRD, user stories, or a MoSCoW backlog before it goes to design or an EGM loop, and when req-elicit reaches its review step.
---

# req-review: the requirements Goldfish

A Goldfish has no memory. It reads the requirements document as a new team member would, with none of the conversation that produced it. That gap is the point: a requirement that only makes sense with the chat context fails the implementer the same way. The Elephant (the `req-elicit` skill or the user) holds the context and decides what to do with each finding.

## Input

- The path to a requirements document. If none is given, use `concepts_brief.md` in the working directory. If that file does not exist, ask the user for the path and stop.
- The expected format is the one `req-elicit` writes: one `### FR-<n> [<tag>] <title>` heading per requirement, each with a **Requirement** line and a **Business need** line. A Won't requirement has a **Reason excluded** line instead of a business need. Non-functional requirements use `### NFR-<n> [<tag>] <title>` headings with the same lines. Other formats are allowed. Review them as they are, and report a format finding if requirements cannot be told apart.

## Lenses

Each lens has a persona file in `agents/`, next to this file:

| Lens | File | Question it asks |
| :--- | :--- | :--- |
| Business need | `agents/business-need.md` | Does each requirement trace to a stated business outcome for a named beneficiary? |
| Implementation leak | `agents/implementation-leak.md` | Does any requirement say how to build it? |
| Ambiguity | `agents/ambiguity.md` | Would two implementers build different things from it? |
| MoSCoW | `agents/moscow.md` | Does each requirement have exactly one tag, and do the tags narrow scope coherently? |
| Reversibility | `agents/reversibility.md` | If this requirement ships and later proves wrong, how hard is it to undo? |

## Workflow

Before Step 1, load the `crisp` skill (`/dimskills:crisp`). If it is not registered, read `../crisp/SKILL.md` relative to this file. Apply its rules to the report and to every chat reply. Never pass the crisp rules to the lens agents: they get only the prompt in Step 2.

### Step 1: Check that Goldfish isolation is possible

Each lens runs as a registered plugin agent: `dimskills:agent-req-business-need`, `dimskills:agent-req-implementation-leak`, `dimskills:agent-req-ambiguity`, `dimskills:agent-req-moscow`, `dimskills:agent-req-reversibility`. Their definitions in the plugin's `agents/` folder enforce the isolation: fresh context, no CLAUDE.md (`omitClaudeMd: true`), and the `Read` tool only. A lens cannot run commands, write files, search the codebase or use the internet.

If the subagent tool (Claude Code: `Agent`) or any of these five agent types is missing, stop. Tell the user that a review without these agents is not a Goldfish review, and that the dimskills plugin must be installed and Claude Code restarted. Never fall back to a general-purpose subagent, because it has every tool. Never review the document yourself in place of the agents.

### Step 2: Spawn the five lenses in parallel

Spawn the five lens agents in the same turn, so no lens sees another lens's output. Resolve the absolute path of the target document first. Send each agent this prompt, with the placeholder filled in, and nothing else:

```
Review this requirements document: <absolute path to the document>.
```

Never add a summary of the conversation, the user's intent, or your own opinion to the prompt. Any context you add breaks the isolation.

### Step 3: Merge the findings

1. Collect the five reports.
2. Merge findings that point at the same requirement and the same defect. Keep the highest severity, and list every lens that raised it.
3. Drop findings that ask for implementation detail. A requirements review must never push "how" into the document.
4. Sort: Blocker, then Major, then Nit. Within a severity, sort by requirement ID.

### Step 4: Write the report

Write `requirements_review.md` next to the reviewed document. Use this template:

```markdown
# Requirements review: <document name>

* **Reviewed file:** <path>
* **Date:** <YYYY-MM-DD>
* **Lenses:** business need, implementation leak, ambiguity, MoSCoW, reversibility

## Summary

<Counts per severity. One sentence on the main risk.>

## Findings

### 1. [Blocker] FR-3: <short defect title>

- **Lenses:** <lens names>
- **Problem:** <what is wrong, quoting the shortest decisive text from the document>
- **Suggested fix:** <a rewrite of the requirement, its need or its tag. Never an implementation.>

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
4. The requirements scored Irreversible, one line each.

Then hand control back. If `req-elicit` called you, it resolves the findings with the user. Otherwise, ask the user which findings to apply. Never edit the requirements document yourself unless the user asks.
