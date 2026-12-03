# Changelog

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
