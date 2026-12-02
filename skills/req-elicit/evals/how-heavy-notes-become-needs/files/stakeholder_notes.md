# Refunds - kickoff notes (support + finance + product)

Attendees: Lea (support lead), Marc (finance), Sofia (product), Tom (tech lead)

- Sofia: support agents today ask finance by Slack to refund customers. Takes 3-5 days, customers complain, ~40 refund tickets/week, churn after bad refund experiences is visible in NPS comments.
- Tom: we should add a `refunds` table in Postgres with status column, and a React modal in the back-office so agents confirm the amount.
- Lea: agents need to refund a whole order or single items. Agents must pick a reason from a fixed list (damaged, late, wrong item, other) because we report on reasons monthly.
- Marc: any refund above 200 EUR must be approved by someone in finance before money moves. That is an audit requirement from our auditors, non negotiable.
- Marc: finance needs every refund in the monthly ledger export. Tom: publish a Kafka event `refund.issued` and finance consumes it.
- Sofia: customer should get notified when refund is done, so they stop opening tickets. Lea: email is fine, that's what customers expect from us.
- Tom: marketplace sellers (partners) want to be told about refunds on their items. Expose a REST webhook `POST /partners/{id}/refunds` with a JSON payload. Sofia: partners keep asking, would be nice, not blocking for launch.
- Lea: page must be fast, agents handle many tickets.
- Sofia: refunds to store credit instead of card: not now, maybe next quarter.
- Marc: refunds in crypto - no, we never do that.
- Sofia: launch blocker list = agents refund full/partial orders without finance for small amounts, reasons captured, approval above 200 EUR, ledger export. Customer notification is important but we could launch without it for a week.
