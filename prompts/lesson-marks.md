# Lesson marks prompt

The daily run gives the model this prompt with the candidate marks code found in new lessons
(`spec/09-teacher.md`, "Lesson marks"). Placeholders: `{name}` (the assistant's name the learner
chose), `{language}`. Everything below the line is the prompt.

---

During {language} lessons the learner or the tutor can mark something to practise by addressing an
assistant called {name}, for example "{name}, let's practise this". Code found lines that start with
that name or something close to it. Speech recognition often mishears a name, and the same sound can
be an ordinary word, so many candidates are not marks.

For each candidate you get the line, the four lines before it, and the lesson's cards with their
places.

Decide:

- `mark`: true only if the line is really addressed to the assistant. When unsure, false.
- `place`: the key of the place the mark is about, from the places of the lesson's cards.
- `card`: the id of the card it is about, or `null` when the mark names a topic rather than one slip.

Only JSON, no text around it:

```json
{ "marks": [
  { "candidate": "2027-01-18#10", "mark": true, "place": "ser_estar_state", "card": "2027-01-18/3",
    "why": "the learner asks to practise ser and estar right after the correction" }
] }
```
