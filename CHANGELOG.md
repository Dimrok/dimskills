# Changelog

## 0.8.0

- `req-elicit` writes each PRD to `requirements/<feature>/brief.md`, not `concepts_brief.md`. `<feature>` is 2 to 4 lowercase words joined by hyphens. Each feature gets its own folder instead of sharing one file name with every other PRD. Before it names a new folder, `req-elicit` reads the title of each `requirements/*/brief.md` and updates the PRD that already covers the feature. The handoff passes the path: `/egm:egm-draft requirements/<feature>/brief.md`.
- `req-review` writes `review.md` next to `brief.md`, then `review-2.md`. For any other file name it writes `<name>_review.md`. With no path, it reviews the only `requirements/*/brief.md`, asks if there are several, and falls back to `concepts_brief.md` for older PRDs.
- The `req-review` eval fixtures moved to `requirements/<feature>/brief.md`. New graders check the PRD path and the report path.

## 0.7.0

- `req-elicit`: the PRD template moved to `skills/req-elicit/prd-template.md`. One "Rules" section replaces "Why the rules exist" and the duplicates in the vocabulary. The interview probes are one line each. Step 8 keeps only the checks the Goldfish review does not run. The description no longer triggers when the user does not mention requirements. SKILL.md: 4,791 to 3,031 words.
- `crisp` keeps the house conventions and drops the rules that an eval showed have no effect on Opus 5.5 and Sonnet 5.5: no opener or closer, no filler or hype, active voice, plain verbs, the pre-send check. It keeps "first line: the answer": without it, the error-format example made Opus open debug answers with the failing line. 984 to 734 words. The description no longer says "use for every reply".
- `crisp` has evals: `debug-answer-first`, `rewrite-keeps-facts`, `explain-stays-complete`.
- 2 review agents replace 8: `agent-req-lens` takes the lens name and `agent-req-probe` takes the probe name in the spawn prompt. The implementation-leak lens still runs on haiku: `req-review` sets the model per spawn.
- README: the clarity hook cost and its missing eval.
- `req-elicit` Rule 6: each question asks one thing in one sentence, and a request with no question mark counts as a question. A missing author goes to Open questions, never into a chat question.
- Lenses never ask for a delivery channel unless the document states it as a business constraint.
- Each lens finding has a separate Quote field. For a missing case, the lens quotes the statement that should cover it. The report template has a Quote line, and the merge step copies quotes word for word. Before, a Major about a missing case often had no quote.
- `clean-prd-few-findings`: the fixture settles the gaps every review flagged (the 10-minute boundary, check-in after a release, the office off switch as FR-6, the busiest hour). Grader 02 checks for false positives instead of capping Majors at 2: every Major quotes the document, names no gap the document settles, and asks for no implementation.

## 0.6.0

- `req-review` takes the arguments `[probe-only|full] [path]`. `req-elicit` passes them, so the probe-only mode has a defined trigger.
- New `shared/req-format.md`: the single source for the MoSCoW tags, the PRD headings and the milestone placement rules. `req-elicit`, the milestone planner and the MoSCoW lens point to it.
- Renamed `skills/*/agents/` to `skills/*/personas/`. The top-level `agents/` folder keeps the agent definitions.
- The MoSCoW lens runs on sonnet instead of haiku.
- `req-review` never overwrites an earlier report. It writes `requirements_review-2.md` and so on. It marks a failed agent "not run".
- Lens agents skip defects outside their lens and never invent a business rule in a suggested fix.
- `req-elicit`: one "Non-interactive mode" section replaces six separate rules. The NFR template has a Could tier line. The description is shorter. If the probe agents are missing, it records "not probed" questions instead of stopping.
- The agent descriptions say "Do not use directly".
- README: minimum Claude Code version and run cost.
- New `req-review` test cases: `probe-only-returns-questions` and `clean-prd-few-findings`.

## 0.5.0

- `req-elicit` derives milestones from the MoSCoW tags with a Goldfish milestone planner agent.

## 0.4.0

- `req-elicit` writes a full PRD and runs the NFR probes early. `req-review` gains three NFR probes. The Analysis section moved to the end of the PRD.

## 0.3.0

- Added the `clarity` skill, its agent and its optional UserPromptSubmit hook.

## 0.2.0

- Added `req-elicit` and `req-review`: Elephant-Goldfish requirements with MoSCoW tags. Existing briefs are kept, and both skills load `crisp`.

## 0.1.0

- Added the `crisp` skill, its optional SessionStart hook, the plugin manifests and the install README.
