# Requirements format and MoSCoW rules

This file is the single source for the MoSCoW tags, the PRD headings and the milestone placement rules. The `req-elicit` and `req-review` skills and their agents read it. Change a rule here, never in a copy.

## MoSCoW tags

- **Must**: the release fails without it. Legal, safety, or core value.
- **Should**: important, painful to drop, but the release still delivers value without it.
- **Could**: nice to have. Build it only if it adds no design cost.
- **Won't**: explicitly out of scope for this release. Record it so nobody builds it or designs for it.

## PRD format

- A functional requirement (FR) carries its tag in its heading: `### FR-<n> [<tag>] <title>`. It has a **Requirement** line, a **Business need** line and **Acceptance criteria**. A Won't FR has a **Reason excluded** line instead of a business need.
- A non-functional requirement (NFR) has no tag in its heading: `### NFR-<n> <title>`. It has a **Quality** line, one threshold line per tier, and a **Business need** line.
- Each NFR threshold line carries exactly one tag: `- **Must:** <threshold>`, `- **Should:** <stricter threshold>`. One NFR can have several tiers. That is not a double tag. Treat each tier as its own item, written "NFR-<n> (<tag> tier)".
- A milestone sits in the "Milestones" section, with the heading `### M-<n> [<tag>] <outcome name>`.
- The "Original Requests" section holds verbatim quotes from the sources. Priority words in the quotes are not tags.
- The "Glossary" section follows the "Actors" section. Its table has the columns Term, Meaning and Avoid. In the FRs, the NFRs, the success metrics and the milestones, the PRD uses only the Term, never a word from the Avoid column.

## Milestone placement rules

1. **M-1 is the MVP.** It holds every Must FR and every Must NFR tier, and nothing else.
2. **Should milestones** come next. Group the Should items into one milestone per distinct business outcome: the items that together give one actor one usable result.
3. **Could milestones** come after the last Should milestone, grouped the same way.
4. One milestone holds items of one tag only.
5. Place NFRs per tier. NFR-1's Must tier sits in M-1. Its Should tier sits in a Should milestone.
6. Every Must, Should and Could FR, and every Must, Should and Could NFR tier, appears in exactly one milestone. A Won't item appears in none.
7. Order milestones by the dependencies the document states, then by the business value the needs state. A milestone depends only on earlier milestones.
8. Name each milestone by the outcome an actor gets, never "Should batch 2". Avoid a one-item milestone unless that item delivers an outcome alone.
9. Write no date or duration the document does not state.
