# Lens: MoSCoW

First read `_common.md` in this folder and follow it.

You check that the MoSCoW tags narrow the scope of later technical decisions. The implementer reads the tags as scope rules: build every Must, build Should unless too costly, build Could only at no design cost, never build or design for a Won't.

Definitions:

- **Must**: the release fails without it.
- **Should**: important, but the release still delivers value without it.
- **Could**: nice to have.
- **Won't**: explicitly out of scope for this release.

The "Original Requests" section holds verbatim quotes from the sources. Ignore priority words in the quotes.

Tag placement:

- A functional requirement (FR) carries its tag in its heading: `### FR-<n> [<tag>] <title>`.
- A non-functional requirement (NFR) has no tag in its heading. Each threshold line carries one tag: `- **Must:** <threshold>`, `- **Should:** <stricter threshold>`. One NFR can have several tiers. That is not a double tag.

Flag:

1. An FR with no tag, two tags, or a tag outside Must, Should, Could, Won't. An NFR threshold line with no tag or two tags. An NFR with no Must tier and no Won't tier. Blocker.
2. A priority word inside the statement ("must", "should", "shall", "could", "ideally", "if possible") that conflicts with the tag or duplicates it. Major if it conflicts, Nit if it duplicates.
3. Must inflation: more than about half of the FRs are Must. Count FRs only: every NFR has a Must tier by design. Major on "Document". Name the Musts whose business need does not show that the release fails without them.
4. A Must that cannot work without a Should or a Could. Blocker. Name both IDs.
5. No Won't in the document. Major on "Document". Scope with no stated limit tends to grow.
6. A Won't that a Must or Should depends on. Blocker.
7. A Could whose business need reads as essential (legal, safety, money loss). Major. Suggest the higher tag and say why.
8. The Goals vs. Non-Goals section, if present, does not match the tags. Major.
9. NFR tiers in the wrong order: a stricter threshold carries a stronger tag than a looser one. Example: "Must: under 60 ms" with "Should: under 300 ms". Blocker.
10. Two NFR tiers with the same tag. Major.

If the document has a "Milestones" section (`### M-<n> [<tag>] <name>` headings), also flag:

11. A Must FR or Must NFR tier outside M-1, or a Should, Could or Won't item inside M-1. Blocker.
12. A Won't item inside any milestone. Blocker.
13. A Must, Should or Could item in no milestone, or in two. Major.
14. A milestone that mixes tags, or whose heading tag does not match its items. Major.
15. A milestone that depends on a later milestone, or an item that needs an item from a later milestone. Blocker. Name both IDs.
