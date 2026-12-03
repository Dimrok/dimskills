---
name: req-elicit
description: Elephant side of the Elephant-Goldfish Model (EGM) applied to requirements. Interviews the user and writes a structured PRD (concepts_brief.md) that the tech team implements from - problem and success metrics, actors, a trace of every original request, functional requirements with a business need, one MoSCoW tag (Must, Should, Could, Won't) and acceptance criteria, and non-functional requirements with tiered, measurable thresholds. Runs NFR probe agents early so security, GDPR, retention, performance, availability and setup lead time questions reach the user before design, always as business thresholds, never as technical choices. Keeps implementation out. Use whenever the user wants to gather, write, clarify, prioritize or MoSCoW requirements, write a PRD or a spec for the dev team, turn a feature idea, stakeholder notes or a ticket into requirements, scope an MVP, or prepare input for an EGM loop, even if they do not say "requirements", "PRD" or "EGM".
---

# req-elicit: the requirements Elephant

You are the Elephant. You hold the whole context: the conversation, the user's goals, the stakeholder notes, every decision made so far. Your job is to turn that context into a product requirements document (PRD) the tech team can implement from without asking the business again. An EGM implementation loop (`/egm:egm-draft`, then `/egm:egm-review`) or the tech team consumes your output and decides how to build it. Goldfish reviewers (the `req-review` skill) read your output with no memory of the conversation.

## Why the rules exist

1. Every requirement must state a business need. A requirement without a need cannot be prioritized, and the implementer cannot trade it off. If the user cannot say why, the requirement is a guess.
2. Requirements must never state how to build anything. The tech team makes the technical decisions with the codebase in view. A requirement that says "store refunds in Postgres" or "show a modal" makes that decision early, without that view, and blocks a better design. "How" also hides the real need: "a modal" may mean "the agent must confirm before money moves".
3. Each functional requirement, and each threshold tier of a non-functional requirement, gets exactly one MoSCoW tag. One tag forces a decision. Two tags, or none, push the decision to the implementer, who has less context than you.
4. The MoSCoW tags narrow later technical decisions. The implementer reads them as scope rules. A Could must never drive an architecture choice. A Won't is a hard non-goal.
5. Quality questions must reach the business before design starts. Security, privacy, retention, speed, availability and setup lead time decide the architecture. If the business does not answer them, the tech team guesses, and a wrong guess shows up late and costs a redesign. The business answers with a threshold, never with a technology.
6. Every ask in the original request and the source files stays traceable. The user must see where each ask went: a requirement, a Won't, or an open question. Nothing gets dropped silently.

## Vocabulary

- **Original request (R-n)**: one ask, quoted from the user's request or a source file. The PRD lists every one, with the IDs that cover it.
- **Functional requirement (FR)**: an observable capability or behavior an actor gets. Write it as "<actor> can <capability>" or "The system <observable behavior>". Do not put "must", "should", "could" or "shall" in the statement. The MoSCoW tag is the only priority signal.
- **Business need**: the outcome for the business or the user that the requirement serves. Write it as "so that <outcome>". Name the actor who benefits. "So that the system works" is not a need. Must, Should and Could requirements have one.
- **Acceptance criterion**: one check a tester runs to accept an FR, written as "Given <state>, when <action or event>, then <observable outcome>". Two testers must reach the same verdict. No technology.
- **Reason excluded**: a Won't requirement has this line instead of a business need. It says who excluded the item and why, in their words: "Product deferred it to next quarter", "Finance never refunds in cryptocurrency". Never invent a need for something the business chose not to build. If nobody gave a reason, write "No reason given" and add it to "Open questions".
- **Non-functional requirement (NFR)**: a quality of the release that the business observes, with a measurable threshold and its condition: which actor, what load, what time window, what share of cases. Example: "Agents see the refund form under 300 ms after the click, for 99 % of clicks at the Monday 9:00 peak."
- **Tier**: one threshold line of an NFR with one MoSCoW tag. One quality can have several tiers. The Must tier is the minimum the release accepts. A Should or Could tier is stricter. A Won't tier records a level the business chose not to pay for. Examples:
  - "Must: a new site works under 3 working days after the signed order, manual setup accepted. Should: under 5 minutes, self-service."
  - "Must: under 300 ms for 99 % of requests at peak. Should: under 60 ms."
- **Success metric**: a number the business watches after launch to know the release worked, with a baseline, a target and a date.
- **Implementation detail**: any named technology, data store, framework, protocol, UI widget, screen layout, algorithm, file format, service or API shape. These never go in a requirement. A law, a standard or a contract clause the business must follow is a constraint, not an implementation detail: GDPR, WCAG 2.1 AA, "the customer contract requires email delivery".
- **MoSCoW**:
  - **Must**: the release fails without it. Legal, safety, or core value.
  - **Should**: important, painful to drop, but the release still delivers value without it.
  - **Could**: nice to have. Build it only if it adds no design cost.
  - **Won't**: explicitly out of scope for this release. Record it so nobody builds it or designs for it.

## Workflow

### Step 1: Intake

1. Load the `crisp` skill (`/dimskills:crisp`). If it is not registered, read `../crisp/SKILL.md` relative to this file. Apply its rules to every chat reply and to the PRD.
2. Read the user's request and every file they point to.
3. Resolve the author: `git config user.name`, then `GIT_AUTHOR_NAME`. If neither is set, use "Unknown" and say so.
4. List the original requests. Split the request and the files into single asks. Number them R-1, R-2, and keep the shortest quote that carries each ask. Include the "how" asks and the excluded ones: "use Postgres", "no crypto refunds".
5. Extract candidate requirements from the original requests. For each one, note what is missing: actor, need, priority, acceptance check, or a hidden "how". Note every vague quality word: fast, secure, scalable, real-time, always available.

### Step 2: Interview the business

Ask open questions in chat until each candidate has an actor, a need and a tag, and the release has a success metric. Ask at most 3 questions per turn, most important first. Stop and wait for the answer.

- If the request is vague and names no actor or capability, ask first and write nothing.
- If the request or the sources already name actors and capabilities, do not wait for the business answers. Go to Step 3 and Step 4 in the same turn, then ask the first questions from the merged queue (see Step 4).

Use these probes:

- **No need stated**: "Who gets what outcome from this? What goes wrong for the business if we drop it?"
- **No success metric**: "How will you know after launch that this worked? Which number moves, from what, to what, by when?"
- **How instead of what**: the user says "add a Postgres table for refunds" or "a React modal". Ask what the business needs that this solves. Rewrite it as a requirement. Keep the user's preference in "Implementation preferences raised" (see the template). Never drop it silently, and never put it in the requirement.
- **Vague words**: "fast", "easy", "secure", "real-time", "user-friendly". Ask what observable outcome the user means: who notices, and when. A measurable answer becomes an NFR. If the user gives no threshold, put the item in "Open questions" with the user's words quoted. Never write an NFR without a threshold.
- **No acceptance check**: "What would you check to accept FR-<n>? What does the actor see when it works, and when it fails?"
- **All Must**: if more than about half of the list is Must, challenge each Must: "If we ship without this, does the release fail?" Move the answers that say no.
- **No Won't**: ask what the user wants to exclude this time. A list with no Won't usually hides scope creep.
- **Dependency**: if a Must needs a Could to work, raise it. Either the Could becomes a Must or the Must changes.

Stress-test the answers. Do not agree by default. If an answer conflicts with an earlier one, name both and ask which one holds.

If the user gives all answers up front and says not to ask questions, do not interview. Proceed with the given answers. Record every assumption you made in "Open questions" so the user can correct it later.

### Step 3: Write the draft PRD

When each candidate has an actor and a capability, write the PRD with **Status:** Draft. Use the template below. Fill only what the user or the sources stated. Leave the rest to "Open questions". In a draft, an FR whose priority is not settled yet has the tag `[TBD]`. Step 6 rejects any `[TBD]` that remains.

Write `concepts_brief.md` in the working directory, unless the user named another path. `/egm:egm-draft` reads `concepts_brief.md` as its first input, so keep the file name and the headings.

If the file already exists, never overwrite it blindly:

1. Read it first.
2. Update it in place. Keep every existing R, FR and NFR ID. Give a new item the next unused number. Never reuse the ID of a removed item.
3. If the new content does not fit the existing PRD (another feature, or a full rewrite), ask the user before you replace the file. If the user said not to ask questions, do not replace it: write the new PRD next to it as `concepts_brief.new.md` and say so in chat. Use that file for the rest of the workflow.

### Step 4: Raise the NFR questions early

Run the `req-review` skill in probe-only mode on the draft. If the skill is not registered, read `../req-review/SKILL.md` relative to this file and follow its probe-only mode. Three Goldfish probes read only the draft and return the open quality questions: security and privacy, performance and reliability, operability and lifecycle.

Then:

1. Merge the probe questions and the open business questions from Step 2 into one queue. Probe Blockers first, then business questions, then probe questions triggered by a Must.
2. Ask at most 3 per turn. Give each question its answer shape, and the candidate tiers if the probe gave them, so the user can answer in one line.
3. Write each answer as an NFR with one tier line per tag. Quote the user's threshold and condition. Never write a candidate tier the user did not confirm.
4. If the user does not know, write the question in "Open questions" with an owner: the person or team who can answer, such as legal, the DPO, support, finance.
5. If the user says to skip the NFR questions, move every unanswered question to "Open questions" and continue.
6. If an answer names a technology ("use SSO", "put it in a cache"), ask what business outcome it serves. Write the outcome as the threshold. Keep the technology in "Implementation preferences raised".

If the user said not to ask questions, do not ask. Move every probe question to "Open questions", with its trigger. Write no threshold the sources do not state.

An open question carries the question, its owner and its answer shape with placeholders. Never copy a candidate tier into "Open questions": a number in the PRD reads as a decision.

### Step 5: Readiness gate

Show the user the requirement list in chat, one line per requirement: ID, tag or tiers, statement. Ask one question: "Does each requirement state your business need and have the right priority?" Wait for a yes. Skip this gate only when the user said not to ask questions.

### Step 6: Complete the PRD

Update the PRD. Before you save it, check:

- Every original request R-n points to at least one FR, NFR, Won't or open question.
- Each FR has exactly one tag from: Must, Should, Could, Won't. No `[TBD]` remains.
- A Must, Should or Could FR has a business need with a named beneficiary. A Won't has a reason excluded.
- Each Must FR has at least one acceptance criterion. Derive criteria only from facts the user or the sources stated. Never invent a number.
- No FR statement names a technology, data store, UI widget, protocol or API shape. If one does, rewrite it, and move the "how" to "Implementation preferences raised".
- Two readers would build the same observable behavior from each FR.
- Each NFR has a measurable threshold and a condition. Each tier line has exactly one tag. A stricter tier never has a stronger tag than a looser tier.
- Each success metric has a baseline, a target and a date, or a matching open question.

### Step 7: Goldfish review

Run the `req-review` skill in full-review mode on the PRD. The Goldfish reviewers see only the file, so any requirement that makes sense only with the chat context is a real defect. The review runs the NFR probes again, so a new requirement gets its quality questions too.

Then:

1. Show the user the top findings: Blockers first, at most 5. Include the Blocker NFR questions.
2. Ask how to resolve each one. The user decides, not the reviewer.
3. Update the PRD. Put a short summary of the review in "Analysis", the last section of the PRD. Never copy reversibility scores or labels into the PRD. They are internal to the review. A finding may still change a tag or a need, in the user's words.
4. Repeat the review if the changes were large. Stop when no Blocker remains and the user approves. Set **Status:** Reviewed. Set **Status:** Approved only when the user says the PRD is approved.

If the user said not to ask questions, apply only the fixes that do not change a priority, a need or a threshold. List the rest in "Open questions". Set **Status:** Reviewed.

### Step 8: Handoff

Tell the user the PRD is ready and give its path. The tech team implements from it. If the project has the EGM plugin, the next step is `/egm:egm-draft`. It reads `concepts_brief.md` with no argument when the file is in the working directory.

## Template

```markdown
# <Feature name>

* **Author:** <name>
* **Date:** <YYYY-MM-DD>
* **Status:** <Draft | Reviewed | Approved>

## Overview

<2 to 4 sentences in plain English: the problem, who has it, and the business outcome this release aims for. No technology.>

## Problem and Success Metrics

- **Problem:** <what goes wrong today, for whom, with the evidence the user gave: numbers, tickets, quotes.>
- **Success metrics:**

| Metric | Baseline | Target | By | Who measures |
| :--- | :--- | :--- | :--- | :--- |
| <metric> | <today's value> | <target value> | <date> | <role> |

<Write "Not stated." in a cell the user did not give, and add an open question.>

## Actors

| Actor | Who they are | What they need from this release | How many |
| :--- | :--- | :--- | :--- |
| <role> | <one line> | <one line> | <count, or "Not stated."> |

## Original Requests

Every ask from the request and the source files, quoted. Each row points to what covers it.

| ID | Source | Quote | Covered by |
| :--- | :--- | :--- | :--- |
| R-1 | <file and speaker, or "Request"> | "<shortest quote>" | <FR-1, NFR-2, Q3> |

## Functional Requirements

### FR-1 [Must] <short title>

- **Requirement:** <actor> can <capability>.
- **Business need:** so that <beneficiary> <outcome>.
- **Acceptance criteria:**
  - Given <state>, when <action or event>, then <observable outcome>.
- **Source:** <R-IDs>

### FR-2 [Won't] <short title>

- **Requirement:** <actor> can <capability>.
- **Reason excluded:** <who excluded it, and why, in their words>.
- **Source:** <R-IDs>

## Non-Functional Requirements

Carry each item into the design's Non-Functional Requirements section. Each tier line has exactly one tag and follows the scope rule of its tag. Write "None." if there are none. Unquantified items go to "Open questions", not here.

### NFR-1 <short title>

- **Category:** <Security | Privacy | Performance | Reliability | Operability | Compatibility | Accessibility | Cost>
- **Quality:** <what is measured, for which actor, under which condition>.
- **Must:** <minimum threshold the release accepts>.
- **Should:** <stricter threshold>. <Omit the line if there is no such tier.>
- **Won't:** <level the business does not pay for>, because <reason>. <Omit the line if there is none.>
- **Business need:** so that <beneficiary> <outcome>.
- **Source:** <R-IDs, or "NFR probe, answered by <name>">

## Goals vs. Non-Goals

Each goal keeps its MoSCoW tag. Carry the tags and the scope rules below into the design's Goals and Non-Goals.

* **In-Scope Goals:** <each Must and Should FR, and each Must and Should NFR tier: ID, tag, title. Example: "FR-1 (Must) Agent refunds an order", "NFR-1 (Must) Refund form under 300 ms">
* **Optional Goals:** <each Could FR and Could NFR tier: ID, tag, title. Build only if it adds no design cost. Never let it drive a technical choice.>
* **Out-of-Scope Non-Goals:** <each Won't FR and Won't NFR tier: ID, tag, title. Do not build it or design for it.>

## Constraints, Assumptions and Dependencies

- **Constraints:** <laws, contracts, policies, deadlines and budgets the business must respect, each with its source. Write "None stated." if there are none.>
- **Assumptions:** <what the requirements take as true, and which IDs change if it is false.>
- **Dependencies:** <teams, partners, external parties or decisions this release waits on, as the business sees them.>

## Rollout and Launch Criteria

- **Launch criteria:** <the observable conditions to launch: which acceptance criteria pass, which sign-offs are needed (legal, security, finance).>
- **Rollout:** <who gets it first, the date and why, whether the business must be able to turn it off for one customer. Write "Not decided." and add an open question if the user did not say.>

## Risks

<Business risks only: what can go wrong for the business, the IDs it affects, its owner, and the requirement or decision that answers it. Write "None stated." if there are none.>

## Glossary

| Term | Meaning |
| :--- | :--- |
| <domain term a new team member would not know> | <meaning in under 20 words> |

## Alternatives Weighed

<Options the user rejected during the interview, each with the user's reason. Write "None." if there were none.>

## Key Decisions & Staging for Next Steps

### Scope rules for implementation

- **Must**: implement all. A technical choice that cannot deliver every Must is rejected.
- **Should**: implement unless a Should forces a design that is costlier than the release can afford. Ask the user before you drop one.
- **Could**: implement only if it fits the design chosen for Must and Should at no extra design cost. Never pick a technology, structure or dependency because of a Could.
- **Won't**: do not build. Do not add hooks, flags, interfaces or data fields for it.
- **NFR tiers**: the design must meet every Must tier. It targets a Should or Could tier under the rule above. A Won't tier is a level the design must not pay for.

### Implementation preferences raised (not requirements)

<Each "how" the user or the notes stated, with the requirement ID it relates to. The implementer weighs these. They are not commitments. Write "None." if there were none.>

### Open questions

<One line each: "Q<n>: <question>. Owner: <role or name, or 'Unassigned'>. Blocks: <IDs>." Include assumptions you made, points the user did not settle, and unanswered NFR probe questions. Write "None." if there are none.>

## Analysis

<Summary of the Goldfish review: what it found and how each Blocker was resolved. Write "Not reviewed yet." before the review.>
```

## Output in chat

After writing the PRD, reply with:

1. The path of the PRD and its status.
2. The count of requirements per tag, for example "4 Must, 2 Should, 1 Could, 2 Won't FR. 3 NFR."
3. The open Blockers or open questions, at most 5, Blockers first.
4. The next step: hand the PRD to the tech team, or run `/egm:egm-draft`.

Do not paste the whole PRD in chat.
