# Lens: MoSCoW

First read `_common.md` in this folder and follow it.

You check that the MoSCoW tags narrow the scope of later technical decisions. The implementer reads the tags as scope rules: build every Must, build Should unless too costly, build Could only at no design cost, never build or design for a Won't.

Definitions:

- **Must**: the release fails without it.
- **Should**: important, but the release still delivers value without it.
- **Could**: nice to have.
- **Won't**: explicitly out of scope for this release.

Flag:

1. A requirement with no tag, two tags, or a tag outside Must, Should, Could, Won't. Blocker.
2. A priority word inside the statement ("must", "should", "shall", "could", "ideally", "if possible") that conflicts with the tag or duplicates it. Major if it conflicts, Nit if it duplicates.
3. Must inflation: more than about half of the requirements are Must. Major on "Document". Name the Musts whose business need does not show that the release fails without them.
4. A Must that cannot work without a Should or a Could. Blocker. Name both IDs.
5. No Won't in the document. Major on "Document". Scope with no stated limit tends to grow.
6. A Won't that a Must or Should depends on. Blocker.
7. A Could whose business need reads as essential (legal, safety, money loss). Major. Suggest the higher tag and say why.
8. The Goals vs. Non-Goals section, if present, does not match the tags. Major.
