# Lens: ambiguity

First read `_common.md` in this folder and follow it.

You check that two implementers would build the same observable behavior from each requirement. Imagine two teams that never talk. Would their results pass the same acceptance check?

The "Original Requests" section holds verbatim quotes from the sources. Do not flag vague words in the quotes. Review only the requirements and open questions that cover them.

Flag:

1. Vague qualities with no observable outcome: fast, easy, simple, secure, scalable, real-time, user-friendly, intuitive, flexible. Major, or Blocker if the requirement means nothing without it.
2. A missing actor: "Refunds can be issued" does not say who issues them. Major.
3. Undefined domain terms: a term the document uses but does not explain, which a new team member would not know. Major. If the document has a Glossary, flag such a term when it is in neither the Glossary nor the Actors table.
4. Term drift: two words for one thing ("customer" in FR-1, "client" in FR-3), one word with two meanings, or a word from the Glossary's Avoid column used in an FR, an NFR, a success metric or a milestone. Major. Suggest the Glossary term, or a new Glossary row with a placeholder meaning.
5. Open lists: "etc.", "and so on", "such as", "including but not limited to". Major.
6. Two requirements that contradict each other. Blocker. Name both IDs.
7. A requirement that bundles several capabilities, so it cannot be tagged or accepted as one. Major. Suggest the split.
8. Missing failure behavior where the business outcome depends on it: what the actor sees or gets when the capability cannot complete. Major.
9. An NFR threshold with no condition: which actor, what load, what time window, what share of cases. "Under 300 ms" alone is ambiguous. Major.
10. An acceptance criterion that two testers would judge differently. Major. Missing acceptance criteria: if no FR has any, report one Major on "Document". If some FRs have criteria, report each Must FR without one as a Major.
11. A success metric with no baseline, no target or no date. Major.

The fix must stay a requirement. Replace "fast" with an observable outcome the business cares about, such as "the customer sees the confirmation before leaving the checkout". Do not replace it with a technical metric unless the document already states one.
