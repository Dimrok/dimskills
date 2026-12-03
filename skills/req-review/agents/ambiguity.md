# Lens: ambiguity

First read `_common.md` in this folder and follow it.

You check that two implementers would build the same observable behavior from each requirement. Imagine two teams that never talk. Would their results pass the same acceptance check?

The "Original Requests" section holds verbatim quotes from the sources. Do not flag vague words in the quotes. Review only the requirements and open questions that cover them.

Flag:

1. Vague qualities with no observable outcome: fast, easy, simple, secure, scalable, real-time, user-friendly, intuitive, flexible. Major, or Blocker if the requirement means nothing without it.
2. A missing actor: "Refunds can be issued" does not say who issues them. Major.
3. Undefined domain terms: a term the document uses but does not explain, which a new team member would not know. Major.
4. Open lists: "etc.", "and so on", "such as", "including but not limited to". Major.
5. Two requirements that contradict each other. Blocker. Name both IDs.
6. A requirement that bundles several capabilities, so it cannot be tagged or accepted as one. Major. Suggest the split.
7. Missing failure behavior where the business outcome depends on it: what the actor sees or gets when the capability cannot complete. Major.
8. An NFR threshold with no condition: which actor, what load, what time window, what share of cases. "Under 300 ms" alone is ambiguous. Major.
9. An acceptance criterion that two testers would judge differently. Major. Missing acceptance criteria: if no FR has any, report one Major on "Document". If some FRs have criteria, report each Must FR without one as a Major.
10. A success metric with no baseline, no target or no date. Major.

The fix must stay a requirement. Replace "fast" with an observable outcome the business cares about, such as "the customer sees the confirmation before leaving the checkout". Do not replace it with a technical metric unless the document already states one.
