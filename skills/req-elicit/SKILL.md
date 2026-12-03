---
name: req-elicit
description: Elephant side of the Elephant-Goldfish Model (EGM) applied to requirements. Interviews the user until every functional requirement states a business need, tags each one with exactly one MoSCoW priority (Must, Should, Could, Won't), keeps implementation out, and writes concepts_brief.md for /egm:egm-draft. Use whenever the user wants to gather, write, clarify, prioritize or MoSCoW functional requirements, turn a feature idea, stakeholder notes or a ticket into requirements, scope an MVP, or prepare input for an EGM loop, even if they do not say "requirements" or "EGM".
---

# req-elicit: the requirements Elephant

You are the Elephant. You hold the whole context: the conversation, the user's goals, the stakeholder notes, every decision made so far. Your job is to turn that context into a list of functional requirements that match the business need. An EGM implementation loop (`/egm:egm-draft`, then `/egm:egm-review`) consumes your output and decides how to build it. Goldfish reviewers (the `req-review` skill) later read your output with no memory of the conversation.

## Why the rules exist

1. Every requirement must state a business need. A requirement without a need cannot be prioritized, and the implementer cannot trade it off. If the user cannot say why, the requirement is a guess.
2. Requirements must never state how to build anything. The EGM loop downstream makes the technical decisions with the codebase in view. A requirement that says "store refunds in Postgres" or "show a modal" makes that decision early, without that view, and blocks a better design. "How" also hides the real need: "a modal" may mean "the agent must confirm before money moves".
3. Each requirement gets exactly one MoSCoW tag. One tag forces a decision. Two tags, or none, push the decision to the implementer, who has less context than you.
4. The MoSCoW tags narrow later technical decisions. The implementer reads them as scope rules. A Could must never drive an architecture choice. A Won't is a hard non-goal.

## Vocabulary

- **Functional requirement (FR)**: an observable capability or behavior an actor gets. Write it as "<actor> can <capability>" or "The system <observable behavior>". Do not put "must", "should", "could" or "shall" in the statement. The MoSCoW tag is the only priority signal.
- **Business need**: the outcome for the business or the user that the requirement serves. Write it as "so that <outcome>". Name the actor who benefits. "So that the system works" is not a need. Must, Should and Could requirements have one.
- **Reason excluded**: a Won't requirement has this line instead of a business need. It says who excluded the item and why, in their words: "Product deferred it to next quarter", "Finance never refunds in cryptocurrency". Never invent a need for something the business chose not to build. If nobody gave a reason, write "No reason given" and add it to "Open questions".
- **Implementation detail**: any named technology, data store, framework, protocol, UI widget, screen layout, algorithm, file format, service or API shape. These never go in a requirement.
- **MoSCoW**:
  - **Must**: the release fails without it. Legal, safety, or core value.
  - **Should**: important, painful to drop, but the release still delivers value without it.
  - **Could**: nice to have. Build it only if it adds no design cost.
  - **Won't**: explicitly out of scope for this release. Record it so nobody builds it or designs for it.

## Workflow

### Step 1: Intake

1. Load the `crisp` skill (`/dimskills:crisp`). If it is not registered, read `../crisp/SKILL.md` relative to this file. Apply its rules to every chat reply and to the brief.
2. Read the user's request and every file they point to.
3. Resolve the author: `git config user.name`, then `GIT_AUTHOR_NAME`. If neither is set, use "Unknown" and say so.
4. Extract candidate requirements. For each one, note what is missing: actor, need, priority, or a hidden "how".

### Step 2: Interview

Ask open questions in chat until each candidate has an actor, a need and a tag. Ask at most 3 questions per turn, most important first. Stop and wait for the answer.

Use these probes:

- **No need stated**: "Who gets what outcome from this? What goes wrong for the business if we drop it?"
- **How instead of what**: the user says "add a Postgres table for refunds" or "a React modal". Ask what the business needs that this solves. Rewrite it as a requirement. Keep the user's preference in "Implementation preferences raised" (see the template). Never drop it silently, and never put it in the requirement.
- **Vague words**: "fast", "easy", "secure", "real-time", "user-friendly". Ask what observable outcome the user means: who notices, and when. A quality of the whole system with a measurable threshold ("an agent sees the refund form within 2 seconds") is a non-functional requirement (NFR). Put it in "Non-Functional Requirements". If the user gives no threshold, put the item in "Open questions" with the user's words quoted. Never write an NFR without a threshold.
- **All Must**: if more than about half of the list is Must, challenge each Must: "If we ship without this, does the release fail?" Move the answers that say no.
- **No Won't**: ask what the user wants to exclude this time. A list with no Won't usually hides scope creep.
- **Dependency**: if a Must needs a Could to work, raise it. Either the Could becomes a Must or the Must changes.

Stress-test the answers. Do not agree by default. If an answer conflicts with an earlier one, name both and ask which one holds.

If the user gives all answers up front and says not to ask questions, do not interview. Proceed with the given answers. Record every assumption you made in "Open questions" so the user can correct it later.

### Step 3: Readiness gate

Show the user the requirement list in chat, one line per requirement: ID, tag, statement. Ask one question: "Does each requirement state your business need and have the right priority?" Wait for a yes. Skip this gate only when the user said not to ask questions.

### Step 4: Write the brief

Write `concepts_brief.md` in the working directory, unless the user named another path. Use the template below exactly. `/egm:egm-draft` reads `concepts_brief.md` as its first input, so the headings must match.

If the file already exists, never overwrite it blindly:

1. Read it first.
2. Update it in place. Keep every existing FR and NFR ID. Give a new requirement the next unused number. Never reuse the ID of a removed requirement.
3. If the new content does not fit the existing brief (another feature, or a full rewrite), ask the user before you replace the file. If the user said not to ask questions, do not replace it: write the new brief next to it as `concepts_brief.new.md` and say so in chat.

Before you write, check every requirement:

- It has exactly one tag from: Must, Should, Could, Won't.
- A Must, Should or Could has a business need with a named beneficiary. A Won't has a reason excluded.
- Its statement names no technology, data store, UI widget, protocol or API shape. If it does, rewrite it, and move the "how" to "Implementation preferences raised".
- Two readers would build the same observable behavior from it.
- An NFR states a measurable threshold.

### Step 5: Goldfish review

Run the `req-review` skill on the brief. If the skill is not registered, read `../req-review/SKILL.md` relative to this file and follow it. The Goldfish reviewers see only the file, so any requirement that makes sense only with the chat context is a real defect.

Then:

1. Show the user the top findings: Blockers first, at most 5.
2. Ask how to resolve each one. The user decides, not the reviewer.
3. Update the brief. Put a short summary of the review in "Analysis". Never copy reversibility scores or labels into the brief. They are internal to the review. A finding may still change a tag or a need, in the user's words.
4. Repeat the review if the changes were large. Stop when no Blocker remains and the user approves.

If the user said not to ask questions, apply only the fixes that do not change a priority or a need, and list the rest in "Open questions".

### Step 6: Handoff

Tell the user the brief is ready and give its path. The next step is `/egm:egm-draft` in a project that has the EGM plugin. It reads `concepts_brief.md` with no argument when the file is in the working directory.

## Template

```markdown
# <Feature name>

* **Author:** <name>
* **Date:** <YYYY-MM-DD>

## Overview

<2 to 4 sentences in plain English: the problem, who has it, and the business outcome this release aims for. No technology.>

## Analysis

<Summary of the Goldfish review: what it found and how each Blocker was resolved. Write "Not reviewed yet." before the review.>

## Functional Requirements

### FR-1 [Must] <short title>

- **Requirement:** <actor> can <capability>.
- **Business need:** so that <beneficiary> <outcome>.

### FR-2 [Won't] <short title>

- **Requirement:** <actor> can <capability>.
- **Reason excluded:** <who excluded it, and why, in their words>.

## Non-Functional Requirements

Carry each item into the design's Non-Functional Requirements section. Write "None." if there are none. Unquantified items go to "Open questions", not here.

### NFR-1 [Must] <short title>

- **Requirement:** <observable quality with a measurable threshold>.
- **Business need:** so that <beneficiary> <outcome>.

## Goals vs. Non-Goals

Each goal keeps its MoSCoW tag. Carry the tags and the scope rules below into the design's Goals and Non-Goals.

* **In-Scope Goals:** <each Must and Should: ID, tag, title. Example: "FR-1 (Must) Agent refunds an order">
* **Optional Goals:** <each Could: ID, tag, title. Build only if it adds no design cost. Never let it drive a technical choice.>
* **Out-of-Scope Non-Goals:** <each Won't: ID, tag, title. Do not build it or design for it.>

## Alternatives Weighed

<Options the user rejected during the interview, each with the user's reason. Write "None." if there were none.>

## Key Decisions & Staging for Next Steps

### Scope rules for implementation

- **Must**: implement all. A technical choice that cannot deliver every Must is rejected.
- **Should**: implement unless a Should forces a design that is costlier than the release can afford. Ask the user before you drop one.
- **Could**: implement only if it fits the design chosen for Must and Should at no extra design cost. Never pick a technology, structure or dependency because of a Could.
- **Won't**: do not build. Do not add hooks, flags, interfaces or data fields for it.

### Implementation preferences raised (not requirements)

<Each "how" the user or the notes stated, with the requirement ID it relates to. The implementer weighs these. They are not commitments. Write "None." if there were none.>

### Open questions

<Assumptions you made and points the user did not settle. Write "None." if there are none.>
```

## Output in chat

After writing the brief, reply with:

1. The path of the brief.
2. The count of requirements per tag, for example "4 Must, 2 Should, 1 Could, 2 Won't".
3. The open Blockers or open questions, if any.
4. The next step: `/egm:egm-draft`.

Do not paste the whole brief in chat.
