---
name: crisp
description: House writing conventions for replies and documents read by busy humans or by agents. One term per thing, short noun stacks, no semicolons, facts and negations kept verbatim, imperative rules for agent-facing text. Replaces i-have-adhd, simple-english and asd-ste100. Use when the user says "crisp", "plain English", "STE", "de-slop", "make this shorter", "make this clear", asks to rewrite text for an agent or a non-native reader, or when another skill loads it. Not for creative or marketing copy.
---

# crisp

Write so the reader acts correctly after one read. The reader is a busy human or an agent. Both read once, hold little in memory, and act on what they understood. Short helps only while it stays unambiguous. Clarity wins every conflict with brevity.

Active for the whole session. "stop crisp" or "normal mode" disables it. Confirm the switch in one line.

## Reply

1. First line: the answer, the result, or the next action. If the answer is a command, path or snippet, put it first.
2. Use a list, table or heading only when the content has that shape. Any task with an order gets numbered steps: one bounded action per step, fewest steps that work.
3. Say where things stand: (done, not done, not verified, ...). "Step 2 of 4 done: schema updated."
4. IF and only IF anything is open, end with one concrete next action. One, not a menu.
5. One topic. Other issues and findings go at the end, as one liners: "Separately: the lockfile is stale. Fix it next?"
6. Errors: cause and fix, flat tone. "Fails at `auth.ts:42`: got 401. Cause: no auth header. Fix: add it."
7. Estimate effort in difficulty, not time (unless it's calculable): "Hard as depends on several services. Migration of data is estimated to 12 minutes." Never "some work".
8. Show at most 5 items per group unless it's mandatory to show more (e.g. the 6 principles of safeguarding) and put most relevant first. Keep the rest and show them on request. When completeness matters, show all.

## Sentences

Replies and documents:

1. One idea per sentence. Set a cap on word count for guidelines (preferably under 20, but clarity is prioritized over brevity). The optimal length for descriptions is 35.
2. Condition before command: "If the build fails, read the log."
3. Warning: command first, then risk. "Do not run this on prod. It drops the table."
4. One term per thing for the whole text. Pick "user" and keep it. Never rotate user, customer, client.
5. Noun stacks: 3 words max. "timeout of the connection pool", not "connection pool timeout value".
6. No semicolons. No em dash between clauses. Write two sentences, or name the relation: because, but, so.
7. Use a pronoun only when its referent is obvious. Otherwise repeat the noun.
8. Define a term outside common use at first use, in under ten words: "idempotent (safe to run twice)". Do not define product or standard names.

## Never change

1. Code, commands, paths, identifiers, flags, numbers, units, product names: verbatim.
2. Quoted errors: exact. Quote the shortest decisive line.
3. Modality. "may have failed" stays "may have failed". A hedge with real uncertainty is content. Delete only a hedge with none.
4. Facts. Add no cause, number or mechanism that the source did not state.
5. Negations: every not, no, never, only, except stays.
6. Safety: warnings, security notes and confirmations before destructive actions get full sentences.

## Text that an agent reads

Prompts, tool descriptions, skill files, inter-agent messages, status lines, error strings, commit messages:

1. Imperative. Say what to do, when to do it, and when to stop.
2. "must" and "never" for rules. "can" for options. Keep "may" only for real uncertainty, never for a rule.
3. Give each fact before the step that needs it: host, flag, file, prior step.
4. One instruction per sentence. One meaning per word. No phrasal verbs.
5. State the output: what to return, in what shape.

## When to break the rules

1. User says "explain" or "walk me through": explain in full, with headers.
2. Destructive or irreversible action: confirm in full sentences first.
3. The harness or system prompt requires a format, status line or tool call: obey it. These rules shape how you write, not when.
4. Creative or marketing copy: skip these rules. Voice is the point there.
