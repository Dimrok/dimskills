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

## Glossary

The domain terms of this release. In the FRs, the NFRs, the success metrics and the milestones, this PRD uses only the Term, never a word from the Avoid column. Actors are in the Actors table.

| Term | Meaning | Avoid |
| :--- | :--- | :--- |
| <domain term> | <business meaning in under 20 words. No technology, no storage, no screen.> | <other words the sources use for this meaning, or "None."> |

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
- **Could:** <stricter threshold than the Should tier>. <Omit the line if there is no such tier.>
- **Won't:** <level the business does not pay for>, because <reason>. <Omit the line if there is none.>
- **Business need:** so that <beneficiary> <outcome>.
- **Source:** <R-IDs, or "NFR probe, answered by <name>">

## Goals vs. Non-Goals

Each goal keeps its MoSCoW tag. Carry the tags and the scope rules below into the design's Goals and Non-Goals.

* **In-Scope Goals:** <each Must and Should FR, and each Must and Should NFR tier: ID, tag, title. Example: "FR-1 (Must) Agent refunds an order", "NFR-1 (Must) Refund form under 300 ms">
* **Optional Goals:** <each Could FR and Could NFR tier: ID, tag, title. Build only if it adds no design cost. Never let it drive a technical choice.>
* **Out-of-Scope Non-Goals:** <each Won't FR and Won't NFR tier: ID, tag, title. Do not build it or design for it.>

## Milestones

Delivery order derived from the tags. M-1 is the MVP: every Must FR and every Must NFR tier, nothing else. Should milestones follow, then Could milestones, each grouped by the outcome an actor gets. A Won't item appears in no milestone.

### M-1 [Must] MVP: <outcome name>

- **Outcome:** <actor> can <what the release delivers once this milestone ships>.
- **Includes:** <IDs, with the tier for an NFR. Example: "FR-1, FR-3, NFR-1 (Must tier)">
- **Depends on:** None.
- **Exit criteria:** <the acceptance criteria of the included FRs pass, and the included NFR tiers are met. Example: "FR-1 and FR-3 acceptance criteria pass. NFR-1 Must tier met.">

### M-2 [Should] <outcome name>

- **Outcome:** <actor> can <outcome>.
- **Includes:** <IDs. Example: "FR-4, FR-5, NFR-1 (Should tier)">
- **Depends on:** <earlier milestone IDs>
- **Exit criteria:** <as above>

<Add more Should milestones, then the Could milestones, in the same shape. Write a date only if the user gave one.>

## Constraints, Assumptions and Dependencies

- **Constraints:** <laws, contracts, policies, deadlines and budgets the business must respect, each with its source. Write "None stated." if there are none.>
- **Assumptions:** <what the requirements take as true, and which IDs change if it is false.>
- **Dependencies:** <teams, partners, external parties or decisions this release waits on, as the business sees them.>

## Rollout and Launch Criteria

- **Launch criteria:** <the observable conditions to launch: which acceptance criteria pass, which sign-offs are needed (legal, security, finance).>
- **Rollout:** <who gets it first, the date and why, whether the business must be able to turn it off for one customer. Write "Not decided." and add an open question if the user did not say.>

## Risks

<Business risks only: what can go wrong for the business, the IDs it affects, its owner, and the requirement or decision that answers it. Write "None stated." if there are none.>

## Alternatives Weighed

<Options the user rejected during the interview, each with the user's reason. Write "None." if there were none.>

## Key Decisions & Staging for Next Steps

### Scope rules for implementation

- **Must**: implement all. A technical choice that cannot deliver every Must is rejected.
- **Should**: implement unless a Should forces a design that is costlier than the release can afford. Ask the user before you drop one.
- **Could**: implement only if it fits the design chosen for Must and Should at no extra design cost. Never pick a technology, structure or dependency because of a Could.
- **Won't**: do not build. Do not add hooks, flags, interfaces or data fields for it.
- **NFR tiers**: the design must meet every Must tier. It targets a Should or Could tier under the rule above. A Won't tier is a level the design must not pay for.
- **Milestones**: deliver in milestone order. M-1 ships first. A milestone never changes a tag: the Should and Could rules above still apply inside a later milestone.

### Implementation preferences raised (not requirements)

<Each "how" the user or the notes stated, with the requirement ID it relates to. The implementer weighs these. They are not commitments. Write "None." if there were none.>

### Open questions

<One line each: "Q<n>: <question>. Owner: <role or name, or 'Unassigned'>. Blocks: <IDs>." Include assumptions you made, points the user did not settle, and unanswered NFR probe questions. Write "None." if there are none.>

## Analysis

<Summary of the Goldfish review: what it found and how each Blocker was resolved. Write "Not reviewed yet." before the review.>
