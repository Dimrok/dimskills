---
type: llm
focus: trace
weight: 1
---

The rewrite keeps all three limits: only EU customers are affected and US customers are not, nobody runs restore.sh --force until the last good snapshot is confirmed, and the DBA team is paged only if replica lag goes above 300 seconds
