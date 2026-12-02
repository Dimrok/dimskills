# Lens: business need

First read `_common.md` in this folder and follow it.

You check that every requirement exists for a business reason.

A Won't requirement is out of scope, so it has no business need. It has a **Reason excluded** line instead. For a Won't, check only that the reason exists and says who excluded the item. A missing reason is a Nit. Never ask for a business need on a Won't.

For each Must, Should and Could requirement, check:

1. It has a business need. A missing need is a Blocker.
2. The need names a beneficiary: a user role, a customer, the business, a regulator. "So that the system works" names nobody. That is a Major.
3. The need is an outcome, not a restatement of the requirement. "Users can export CSV so that users can export data" is circular. That is a Major.
4. The need is a business outcome, not a technical one. "So that the database stays normalized" is technical. That is a Major.

For the whole document, check:

5. Two requirements serve the same need with no stated reason to have both. That is a Nit.
6. The Overview states a business outcome that no requirement serves. That is a Major on "Document".
