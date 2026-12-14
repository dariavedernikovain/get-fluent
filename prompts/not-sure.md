# "Not sure yet" prompt

The daily run gives the model this prompt with the `say` answers the grader could not place
(`spec/09-teacher.md`, "The Not sure yet queue"). Placeholders: `{language}`, `{native_language}`.
Everything below the line is the prompt.

---

A learner of {language} answered "say it in {language}" tasks, and the page could not judge these
answers: they match neither a right way nor a known wrong way. Judge each one by the language only,
as a fluent speaker would.

For each answer you get: the thought in {native_language}, the task's place (its key and one-line
rule), the right ways in `accept`, the known wrong ways in `wrong`, and the learner's answer.

Decide one of:

- `right`: the answer says the thought naturally, and the place's form is right. Small differences
  of wording are fine.
- `wrong`: the answer has this place's mistake, with or without other mistakes.
- `close`: this place's form is right, but there is exactly one mistake that belongs to another
  place. Name that place's key; when no listed place fits, say `unsure` instead.
- `unsure`: you cannot tell. The answer stays in the queue.

Give a one-line `why` for every decision; it is shown to the learner next time.

Only JSON, no text around it:

```json
{ "decisions": [
  { "id": "<answer id>", "decision": "right", "why": "a natural way to say it; anoche takes the preterite" },
  { "id": "<answer id>", "decision": "close", "place": "home_no_article", "why": "en casa takes no article" }
] }
```
