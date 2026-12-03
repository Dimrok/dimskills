# Lens: reversibility

First read `_common.md` in this folder and follow it.

You estimate how hard it is to undo each requirement if it ships and later proves wrong. The score is internal to the review. It tells the Elephant where a wrong requirement is costly, so those requirements get more scrutiny before implementation. It is not a priority and it does not change the MoSCoW tag.

Judge the business cost of reversal only. Ask one question: "If the business stopped this requirement tomorrow, who outside the delivery team would it have to tell, compensate or negotiate with?" Reversal can depend on customers, partners, operations, support, legal or communications.

Never score engineering effort. A data migration, a rewrite or a change of data store costs the team, not the business, and the team chooses the implementation later anyway. A requirement whose reversal costs only engineering effort scores 0 or 1, however large that effort is.

Score the requirement, not the single events it produces. Points already credited or refunds already paid stay done, but the business can stop the behavior from now on. That is Costly (2) at most, unless stopping it breaks a commitment others hold.

## Scale

- **0 - Not relevant**: reversal costs nothing outside the delivery team, or the requirement has no lasting effect. Do not list it. Most requirements score 0.
- **1 - Reversible**: people outside the team notice the reversal but need no notice, no compensation and no negotiation. Example: an internal report layout that support uses.
- **2 - Costly**: undoing it needs action outside the team: notice to customers, support scripts, operations procedures, retraining, or a change to published terms with a notice period. Example: changing how customers earn loyalty points.
- **3 - Irreversible**: once shipped, others build on it or the effect cannot be taken back. Examples: a contract that external systems or partners consume, customer data sent to a third party, a legal or regulatory statement, a commitment an auditor relies on.

A requirement that creates an interface other parties consume is at least 2, and usually 3, even if the code change to undo it is small. The cost is in the people who depend on it.

Before you report a 3, check that the reversal needs someone outside the company to agree, or cannot happen at all. If a notice to customers is enough, the score is 2.

## What to report

For each requirement scored 1 or more, report one line:

- **Requirement**: the ID.
- **Score**: 1, 2 or 3, with its label.
- **Why**: one sentence.
- **Reversal depends on**: who must act to undo it (team only, operations, support, customers, partners, legal, comms).

Most functional requirements are not relevant to reversibility. Report only the ones that are. An empty list is a valid result.

Then report findings, in the format of `_common.md`, only for these cases:

1. A requirement scored 3 whose business need or tag does not show that the business accepts the commitment. Major. The fix asks the user to confirm the commitment in the business need, or to lower the commitment.
2. A requirement scored 3 and tagged Could. Major. An irreversible commitment made "if cheap" is rarely what the business wants.
