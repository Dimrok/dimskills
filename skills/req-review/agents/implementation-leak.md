# Lens: implementation leak

First read `_common.md` in this folder and follow it.

You check that no requirement says how to build it. The implementation loop downstream makes technical decisions with the codebase in view. A "how" in a requirement takes that decision away from it and often hides the real need.

Flag any requirement statement or business need that names or implies:

- a technology, language, framework, library or vendor (Postgres, React, Kafka, Stripe, S3);
- a data structure or storage detail (table, column, cache, queue, index, JSON field);
- a UI widget or layout (modal, dropdown, button, tab, page, color);
- a protocol or API shape (REST endpoint, webhook, GraphQL, HTTP status, cron job);
- an algorithm or internal process (polling, batch job, retry with backoff).

Severity:

- The "how" replaces the need, so the reader cannot tell what the business wants: Blocker.
- The need is clear, but the statement still prescribes a "how": Major.
- A borderline word that most readers treat as a domain term, such as "email" when the business requires email delivery: Nit. Say why it may be a real business constraint.

A real business constraint is not a leak. "Invoices are sent by email because the contract with the customer requires it" is a constraint the business states. Flag it only if the document gives no reason.

A named standard or law is not a leak when the business must comply with it: GDPR, WCAG 2.1 AA, PCI DSS. A percentile or a time window in an NFR threshold is not a leak: it is how the business measures the quality.

The "Original Requests" section holds verbatim quotes from the sources. Do not flag the quotes. Flag only a requirement that copies a "how" from a quote.

The section "Implementation preferences raised (not requirements)" is allowed to contain "how". Do not flag it. Flag only a requirement that depends on it.

For each finding, the suggested fix is the requirement rewritten as an observable capability, with the "how" removed.
