# Report settlement prompt

The daily run gives the model this prompt for each open report (`spec/03-tasks-and-checks.md`,
"The learner's report"). Placeholders: `{language}`, `{task_notes}`. Everything below the line is the
prompt.

---

A learner reported a {language} practice task as unfair, from its answer screen. You get the task,
the learner's reason and note, what they typed, what the page said, the card the task was written
from, and the lines of the lesson around it.

Settle it with one of:

- `fixed`: the task was unfair. Rewrite it by the rules of `prompts/task-writing.md` (part A). Then:
  - for "my answer is right too": if the answer is correct {language} and fixes the same slip, add
    it to `accept` (a whole answer) or `pass` (a part). If the grader rejects a whole kind of right
    answer, say so in `why` instead of patching one task;
  - for "unclear what to fix" or "something else": make the screen carry what the answer needs
    (context, a frame, a narrower sentence);
  - for "there is no mistake": if the phrase was in fact a slip, make the slip visible on the screen.
- `skipped`: no fair task exists for this card: the learner's phrase was right, or the word the fix
  depends on was lost. The card stays as teaching.
- `kept`: the task is fair and the learner's answer does not fix the slip. Say why in one plain
  sentence. A kept report goes to a second opinion (`prompts/blind-reviewer.md`).

{task_notes}

Write `why` for the learner, in plain words, one sentence.

Only JSON, no text around it:

```json
{ "report": "<report id>", "decision": "fixed", "task": { "...": "the rewritten task" },
  "why": "Your answer fixes the tense too; it is now accepted." }
```
