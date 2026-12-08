---
tags: [crisp]
max_turns: 3
timeout_seconds: 300
allowed_tools: []
---

Rewrite this incident note for the on-call engineer, who will read it once at 3 a.m. and act on it:

"So, basically, it's worth noting that the nightly backup job on db-prod-2 may have failed at around 02:14 UTC — we're not 100% sure yet; the logs are kind of incomplete. It's really important that nobody runs `restore.sh --force` until we've confirmed which snapshot is the last good one, because it actually overwrites the live database without asking. The last snapshot we know is good is from 2026-12-06 at 23:00 UTC. Customers in the EU region only (not US) might see stale data for up to 6 hours. Please don't page the DBA team unless the replica lag goes above 300 seconds."
