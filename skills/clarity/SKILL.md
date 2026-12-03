---
name: clarity
description: Reviews a prompt before anyone acts on it. An isolated Opus agent with no conversation history finds ambiguity, missing goals, false premises and anchored guesses (a suggested answer such as "Is it a cache issue?" that shadows the right one), rewrites the prompt into its simplest one-reading form, and returns at most four questions with suggested answers. Use when the user says "clarity", "clarify this prompt", "is this prompt clear", "improve my prompt", "rewrite this prompt", "de-bias this question", or runs /dimskills:clarity, and whenever the clarity hook asks for it.
---

# clarity: the prompt Goldfish

A prompt that reads clearly to its author often has gaps that only the author can fill from memory. A suggested answer inside the prompt ("Is it a cache issue?") narrows the search before the problem is understood, and the assistant tends to confirm it. The clarity agent reads the prompt with no memory of the conversation, so it sees only what the prompt says.

## Modes

- **Manual mode**: the user runs `/dimskills:clarity <prompt>` or asks to clarify a prompt. Output the clarified prompt and stop. Never execute it.
- **Hook mode**: the user's current message is a plain task, not a request to clarify, and `CLARITY HOOK ACTIVE` (from `hooks/clarity-always.sh`) was injected for that message. Clarify the message, then execute the clarified prompt as the task.

Manual mode always wins. The hook injects its text on every turn while its flag file exists, and old injections stay in history. So an explicit request to clarify is manual mode, even when the hook text is present.

## Input

- Manual mode: the prompt is the text after the command, or the text the user quotes or pastes. If there is none, ask the user to paste the prompt and stop.
- Hook mode: the prompt is the user's current message, verbatim.
- Pass only the prompt. Never add conversation history, a summary, the user's intent as you understand it, or your opinion. Any context you add breaks the isolation, and your own anchors leak into the review.

## Workflow

Before Step 1, load the `crisp` skill (`/dimskills:crisp`). If it is not registered, read `../crisp/SKILL.md` relative to this file. Apply its rules to every chat reply.

### Step 1: Check that isolation is possible

The review runs as the registered plugin agent `dimskills:agent-clarity`. Its definition enforces the isolation: fresh context, no CLAUDE.md, Opus, and the `Read` tool only.

If the subagent tool (Claude Code: `Agent`) or `dimskills:agent-clarity` is missing, stop. Tell the user that the dimskills plugin must be installed or updated, and Claude Code restarted. Never fall back to a general-purpose subagent, because it has every tool and the full CLAUDE.md. Never review the prompt yourself in place of the agent.

### Step 2: First review

Spawn `dimskills:agent-clarity` with this prompt and nothing else:

````
Clarify this prompt:

```text
<the prompt, verbatim>
```
````

The agent returns a `verdict`, a clarified prompt, a list of changes and up to four questions.

### Step 3: Ask the questions

If the verdict is `clear`, go to Step 5.

If the verdict is `unclear`, ask all questions in one AskUserQuestion call. Use each question as is. Use the agent's suggested answers as options, the recommended one first. AskUserQuestion adds a free-text answer itself. Write a header of at most 12 characters per question.

If AskUserQuestion is not available (for example, a non-interactive run), print the questions with their suggested answers as a numbered list, print the provisional clarified prompt, and stop. Do not execute anything.

### Step 4: Final review

Spawn a fresh `dimskills:agent-clarity` with this prompt and nothing else:

````
Clarify this prompt:

```text
<the original prompt, verbatim>
```

The user answered these questions:

1. <question>: <answer, verbatim>
````

Use the result as the final clarified prompt. Ask questions at most twice in total. If the second review is still `unclear`, ask its questions once more, then use the provisional prompt from that review and list the open points.

### Step 5: Output

Show:

1. The clarified prompt, in a fenced `text` block so the user can copy it.
2. The changes, as the agent listed them. Removed anchors first.

Manual mode: stop here. Never execute the clarified prompt, even if it looks safe.

Hook mode: if the verdict was `clear` and the agent listed no changes, skip the output and do the task. Otherwise show the output, then do the task that the clarified prompt states, as if the user had sent it.

## Scope

The agent sees one prompt. It does not see earlier messages, so it cannot remove an anchor set earlier in the session. To check one, include it in the prompt you clarify.
