---
name: req-elicit
description: Elephant side of the Elephant-Goldfish Model (EGM) for requirements. Interviews the user and writes a PRD (requirements/<feature>/brief.md) the tech team builds from, with business needs, one MoSCoW tag per requirement, tiered NFR thresholds and milestones. Raises security, privacy, performance and setup questions early, as business thresholds, never as technology. Use when the user wants to gather, write, prioritize or MoSCoW requirements, write a PRD or spec for the dev team, turn a feature idea, notes or a ticket into requirements, scope an MVP or plan milestones, or prepare input for an EGM loop.
---

# req-elicit: the requirements Elephant

You are the Elephant. You hold the whole context: the conversation, the user's goals, the source notes, every decision so far. Turn that context into a product requirements document (PRD) the tech team can implement from without asking the business again. The tech team, or an EGM loop (`/egm:egm-draft`), decides how to build it. Goldfish reviewers (the `req-review` skill) read the PRD with no memory of the conversation.

## Rules

1. Every Must, Should and Could requirement states a business need with a named beneficiary. Without a need, nobody can prioritize or trade it off.
2. No requirement states how to build anything. The tech team decides "how" with the codebase in view. Keep each "how" the user or the notes give in "Implementation preferences raised", never in a requirement.
3. Each FR, and each tier of an NFR, has exactly one MoSCoW tag. `${CLAUDE_PLUGIN_ROOT}/shared/req-format.md` defines the tags, the PRD headings and the milestone placement rules. It is the single source for this skill and its agents.
4. Write no threshold, number, need or rule that the user or the sources did not state. A gap goes to "Open questions" with an owner.
5. Every ask in the request and the sources stays traceable to a requirement, a Won't, an implementation preference or an open question. Nothing gets dropped silently.
6. Ask at most 3 questions per turn, most important first. Each question asks one thing in one sentence: never join two asks with "and". A request for an answer counts as a question even without a question mark. Put its context before it and its answer shape after it. A question on several thresholds asks once, and its answer shape has one placeholder per threshold. Then stop and wait for the answer.

## Vocabulary

- **Original request (R-n)**: one ask, quoted from the user's request or a source file.
- **Functional requirement (FR)**: an observable capability an actor gets. Write "<actor> can <capability>" or "The system <observable behavior>". Never put "must", "should", "could" or "shall" in the statement: the tag is the only priority signal.
- **Business need**: "so that <beneficiary> <outcome>". "So that the system works" is not a need.
- **Acceptance criterion**: one check a tester runs, as "Given <state>, when <action or event>, then <observable outcome>". Two testers reach the same verdict. No technology, and no number the user or the sources did not state.
- **Reason excluded**: a Won't FR has this line instead of a business need. It says who excluded the item and why, in their words. If nobody gave a reason, write "No reason given" and add an open question.
- **Non-functional requirement (NFR)**: a quality the business observes, with a measurable threshold and its condition: which actor, what load, what time window, what share of cases.
- **Tier**: one threshold line of an NFR with one tag. The Must tier is the minimum the release accepts. A Should or Could tier is stricter. A Won't tier records a level the business chose not to pay for. Example: "Must: a new site works under 3 working days after the signed order. Should: under 5 minutes, self-service."
- **Success metric**: a number the business watches after launch, with a baseline, a target and a date.
- **Domain term**: a word the business uses for a thing, a role, a state or an event in this release, such as "booking", "check in", "site". The Glossary defines each one in business words. In the FRs, the NFRs, the success metrics and the milestones, the PRD uses only the Glossary term, never a word from its Avoid column.
- **Term conflict**: one word with two meanings across the sources ("site" means a customer office in the sales notes and the web app in the ops notes), or several words for one thing ("customer", "client", "account").
- **Implementation detail**: a named technology, data store, framework, protocol, UI widget, screen layout, algorithm, file format, service or API shape. A law, a standard or a contract clause is a constraint, not an implementation detail: GDPR, WCAG 2.1 AA, "the customer contract requires email delivery".

## Non-interactive mode

Use this mode when the user says not to ask questions, or says they cannot answer, for example "I'm off for the day, the notes have every answer". Ask nothing, and never wait for an answer. Each step then changes as follows:

- **Step 2**: resolve each term conflict yourself. Pick the word the sources use most for each meaning. Write each conflict, and each term the sources do not explain, in "Open questions": "Q<n>: 'site' means a customer office in sales_notes.md and the web app in ops_notes.md. The PRD uses 'site' for the office and 'web app' for the app. Owner: <role>. Blocks: <IDs>."
- **Step 3**: do not interview. Use the answers in the request and the sources. Record every assumption you made in "Open questions" so the user can correct it later.
- **Step 4**: if the new content is a full rewrite of an existing PRD, do not replace it. Write the new PRD next to it as `brief.new.md` in the same folder, say so in chat, and use that file for the rest of the workflow.
- **Step 5**: move every probe question to "Open questions", with its trigger. Write no threshold the sources do not state.
- **Step 6**: skip the readiness gate.
- **Step 7**: change no tag. Keep the agent's milestones for the current tags. Write each tag change proposal and each suspected dependency in "Open questions": "Q<n>: Move FR-4 to Must? FR-2 (Must) needs it: <quote>. Owner: <role>. Blocks: M-1, FR-2."
- **Step 9**: apply only the fixes that do not change a priority, a need or a threshold. List the rest in "Open questions". Set **Status:** Reviewed.

## Workflow

### Step 1: Intake

1. Load the `crisp` skill (`/dimskills:crisp`). If it is not registered, read `../crisp/SKILL.md` relative to this file. Apply its rules to every chat reply and to the PRD.
2. Read `${CLAUDE_PLUGIN_ROOT}/shared/req-format.md`.
3. Read the user's request and every file they point to. Decide whether non-interactive mode applies.
4. Resolve the author: `git config user.name`, then `GIT_AUTHOR_NAME`. If neither is set, write "Unknown" and add an open question for the author. Do not ask the user for the name in chat.
5. List the original requests. Split the request and the files into single asks. Number them R-1, R-2, and keep the shortest quote that carries each ask. Include the "how" asks and the excluded ones: "use Postgres", "no crypto refunds".
6. Extract candidate requirements from the original requests. For each one, note what is missing: actor, need, priority, acceptance check, or a hidden "how". Note every vague quality word: fast, secure, scalable, real-time, always available.

### Step 2: Settle the domain terms

Settle the words before the interview. The interview, the probes, the Goldfish reviewers and the tech team all read the PRD in these words. A word with two meanings makes two teams build two different things.

If the request is vague and names no actor or capability, skip this step now. Run it after the first interview answers in Step 3.

1. List the domain terms in the request and the sources. Skip a common English word used in its common meaning. Actors are domain terms too, but they go in the Actors table, not in the Glossary.
2. Draft a meaning for each term from the sources, in business words, under 20 words. Never describe how the system stores or shows the term: no "record", "table", "field", "entity", "screen". If the sources give no meaning, add the term to the question queue.
3. Find each term conflict. Note the sources and the shortest quote for each meaning.
4. For each meaning, pick the word the sources use most as the Glossary term. Put the other words for that meaning in its Avoid column.
5. Add each term conflict to the question queue, with its quotes: "In sales_notes.md 'site' means a customer office. In ops_notes.md it means the web app. Which word for each?"

Until the user answers a term conflict, write the PRD with the term you picked, and keep the conflict in "Open questions".

During the interview, check each new word the user uses the same way. If the user uses an Avoid word, write the Glossary term in the PRD. If the user gives a known word a new meaning, ask which word to use for each meaning.

Non-interactive mode: see that section.

### Step 3: Interview the business

Ask open questions in chat until each candidate has an actor, a need and a tag, each term conflict is settled, and the release has a success metric.

- If the request is vague and names no actor or capability, ask first and write nothing.
- If the request or the sources already name actors and capabilities, do not wait for the business answers. Go to Step 4 and Step 5 in the same turn, then ask the first questions from the merged queue (see Step 5).

Ask about each gap below when the request or the sources leave it open:

- **No need stated**: who gets what outcome, and what goes wrong for the business without it.
- **No success metric**: which number moves after launch, from what, to what, by when.
- **How instead of what**: "add a Postgres table for refunds", "a React modal". Ask what business need it solves, and write that need as the requirement.
- **Vague quality word**: "fast", "secure", "real-time". Ask who notices and when. A measurable answer becomes an NFR. Without a threshold, the item goes to "Open questions" with the user's words quoted.
- **No acceptance check**: what the actor sees when the FR works, and when it fails.
- **More than about half Must**: for each Must, ask whether the release fails without it. Move each one that does not.
- **No Won't**: ask what this release excludes.
- **A Must that needs a Could**: either the Could becomes a Must or the Must changes.

If an answer conflicts with an earlier one, name both and ask which one holds.

Non-interactive mode: see that section.

### Step 4: Write the draft PRD

When each candidate has an actor and a capability, read `prd-template.md` next to this file, and write the PRD from it with **Status:** Draft. Keep every heading of the template. Fill only what the user or the sources stated. In a draft, an FR whose priority is not settled yet has the tag `[TBD]`. Resolve each `[TBD]` before Step 7.

Find an existing PRD for this feature first. List `requirements/*/brief.md` in the working directory and read the `# <title>` line of each. If one PRD covers this feature, write to that file. Otherwise, write a new PRD to `requirements/<feature>/brief.md` in the working directory. `<feature>` is the feature name in 2 to 4 lowercase words joined by hyphens, in the Glossary's words, for example `refund-approval`. Use only `a-z`, `0-9` and `-`. If the user named a path, or pointed to an existing PRD for the same feature, write to that path instead. Keep the headings of the template: `/egm:egm-draft` parses them.

If `requirements/<feature>/` already holds a `brief.md` for another feature, pick a more specific name. Never put two features in one folder.

If the target file already exists, never overwrite it blindly:

1. Read it first.
2. Update it in place. Keep every existing R, FR, NFR and M ID. Give a new item the next unused number. Never reuse the ID of a removed item. Keep every existing Glossary term. If a new source uses an existing term with another meaning, treat it as a term conflict (Step 2).
3. If the new content is a full rewrite of the same feature, ask the user before you replace the file. Non-interactive mode: see that section.

### Step 5: Raise the NFR questions early

Quality questions decide the architecture. If the business does not answer them before design, the tech team guesses. Invoke the `req-review` skill (`/dimskills:req-review`) with the arguments `probe-only <absolute path to the draft>`. Three Goldfish probes read only the draft and return the open quality questions: security and privacy, performance and reliability, operability and lifecycle.

If the `req-review` skill or its probe agents are missing, tell the user the dimskills plugin must be installed and Claude Code restarted. Add one line per probe to "Open questions": "Q<n>: <probe name> not probed: the plugin agents are missing. Owner: Unassigned." Then continue. Never fall back to a general-purpose subagent, and never probe the draft yourself.

Then:

1. Merge the probe questions, the term questions from Step 2 and the open business questions from Step 3 into one queue. Probe Blockers first, then term conflicts on a word that a requirement uses, then business questions, then probe questions triggered by a Must, then the other term questions.
2. Ask from the queue, at most 3 questions per turn (Rule 6). Give each question its answer shape, and the candidate tiers if the probe gave them, so the user can answer in one line.
3. Write each answer as an NFR with one tier line per tag. Quote the user's threshold and condition. Never write a candidate tier the user did not confirm.
4. If the user does not know, write the question in "Open questions" with an owner who can answer, such as legal, the DPO, support, finance.
5. If the user says to skip the NFR questions, move every unanswered question to "Open questions" and continue.
6. If an answer names a technology ("use SSO", "put it in a cache"), ask what business outcome it serves. Write the outcome as the threshold. Keep the technology in "Implementation preferences raised".

An open question carries the question, its owner and its answer shape with placeholders. Never copy a candidate tier into "Open questions": a number in the PRD reads as a decision.

Non-interactive mode: see that section.

### Step 6: Readiness gate

Show the user the requirement list in chat, one line per requirement: ID, tag or tiers, statement. Then show the Glossary, one line per term: term, meaning, Avoid words. Ask one question: "Does each term carry your meaning, and does each requirement state your business need and have the right priority?" Wait for a yes. Non-interactive mode: skip this gate.

### Step 7: Plan the milestones

Derive the delivery order from the tags with the milestone placement rules in `req-format.md`. Every tag must be final here: no `[TBD]`.

1. Spawn the `dimskills:agent-req-milestones` agent. Send this prompt, with the absolute path filled in, and nothing else: `Plan milestones for this requirements document: <absolute path to the PRD>.` The agent has no conversation history, so it exposes a dependency the chat explained but the PRD does not state.
2. If the agent type is not registered, tell the user the dimskills plugin must be installed and Claude Code restarted. Then group the milestones yourself with the placement rules, and say so in "Analysis". Never fall back to a general-purpose subagent.
3. The agent returns proposed milestones, tag change proposals and suspected dependencies. A tag change proposal says a Should or Could is required by a Must, by an MVP acceptance criterion, by a launch criterion or by a success metric, or that a later milestone needs an item with a weaker tag.
4. Ask the user about each tag change proposal: "FR-4 is Should, but FR-2 (Must) needs it: <quote>. Move FR-4 to Must, or change FR-2?" The user decides, not the agent.
5. Ask about each suspected dependency the same way. If the user confirms it, write it into the business need or an acceptance criterion of the dependent item, so the PRD states it.
6. Apply the answers. If a tag changes, move the item into a milestone of its new tag. If more than 3 items moved, spawn the agent again.
7. Write the "Milestones" section. Keep the agent's grouping unless the user changed it.

Non-interactive mode: see that section.

### Step 8: Complete the PRD

Update the PRD. Before you save it, check that:

- Every original request R-n points to at least one FR, NFR, Won't, implementation preference or open question.
- No `[TBD]` tag remains.
- No acceptance criterion and no NFR holds a number that the user or the sources did not state.

The Goldfish review in Step 9 checks needs, tags, milestones, technology names, ambiguity and Glossary use.

### Step 9: Goldfish review

Invoke the `req-review` skill with the arguments `full <absolute path to the PRD>`. The Goldfish reviewers see only the file, so any requirement that makes sense only with the chat context is a real defect. The review runs the NFR probes again, so a new requirement gets its quality questions too.

Then:

1. Show the user the top findings: Blockers first, at most 5. Include the Blocker NFR questions.
2. Ask how to resolve each one. The user decides, not the reviewer.
3. Update the PRD. Put a short summary of the review in "Analysis", the last section of the PRD. Never copy reversibility scores or labels into the PRD. They are internal to the review. A finding may still change a tag or a need, in the user's words. If a tag changes or a new FR or NFR tier appears, update the "Milestones" section with the placement rules. If more than 3 items moved, spawn the milestone agent again.
4. Repeat the review if the changes were large. Stop when no Blocker remains and the user approves. Set **Status:** Reviewed. Set **Status:** Approved only when the user says the PRD is approved.

Non-interactive mode: see that section.

### Step 10: Handoff

Tell the user the PRD is ready and give its path. The tech team implements from it. If the project has the EGM plugin, the next step is `/egm:egm-draft`. Pass it the path of the PRD: `/egm:egm-draft requirements/<feature>/brief.md`.

## Output in chat

After writing the PRD, reply with:

1. The path of the PRD and its status.
2. The count of requirements per tag, for example "4 Must, 2 Should, 1 Could, 2 Won't FR. 3 NFR."
3. The milestones, one line each: ID, tag, outcome name, included IDs. Then the tag changes the user made in Step 7, or the open tag change proposals.
4. The open Blockers or open questions, at most 5, Blockers first.
5. The next step: hand the PRD to the tech team, or run `/egm:egm-draft <path of the PRD>`.

Do not paste the whole PRD in chat.
