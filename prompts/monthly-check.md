# Monthly check prompt

The daily run gives the model this prompt when it makes a monthly form (`spec/11-measurement.md`).
Placeholders: `{learner}`, `{language}`, `{topics}`. Everything below the line is the prompt.

---

You write part of a monthly check for {learner}, who learns {language}. The check measures whether
a place holds up on sentences {learner} has never practised. You never see the learner's held-out
slips or earlier forms; code compares what you write with them and refuses anything too close.

For each place you get its key, its one-line rule, its wiki section, and the phrases already used
in practice for it (so you can avoid them).

For each place write:

1. **New sentences** (`CHECK_NEW` of them): a sentence with exactly one mistake, of this place
   only, as a `fix` task by the rules of part B of `prompts/task-writing.md`: `said`, `accept`,
   `hint`, `point`. Not a copy or a near copy of a practice phrase. A different topic from {topics}
   each time.
2. **Judgments** (`CHECK_JUDGMENTS` of them): short sentences to be judged "Correct or Wrong?"
   within a few seconds. Half are correct; half have exactly one mistake of this place. Short
   enough to read in two or three seconds, with familiar words.

Nothing about the learner or the people around them, no names, no dates, no numbers.

Only JSON, no text around it:

```json
{ "places": [
  { "place": "preterite_finished_time",
    "new": [ { "said": "El lunes pasado voy al dentista.", "accept": ["El lunes pasado fui al dentista."],
               "hint": "a finished time: not the present", "point": "el lunes pasado + preterite: fui." } ],
    "judgments": [ { "text": "Ayer comí con mis padres.", "correct": true },
                   { "text": "Anoche veo una película.", "correct": false } ] }
] }
```
