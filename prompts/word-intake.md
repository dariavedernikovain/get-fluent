# Word intake prompt

The daily run gives the model this prompt with the day's word candidates (`spec/07-words.md`,
Intake). Placeholders: `{learner}`, `{language}`, `{native_language}`, `{learner_about}`, `{core}`
(the profile's "Word intake" level), `{items}` (the profile's "Items" section). Everything below the
line is the prompt.

---

You decide which words from {learner}'s lessons enter their {language} word deck. {learner_about}
Their native language is {native_language}.

Each candidate comes with its card (the word or expression, its definition or meaning, the tutor's
line) and the context of the lesson.

**Accept** a candidate when it is a lexical unit, not a rule and not a form of a word; above
{core}; one unit, not the name of a category; and not a plain everyday compound the learner
obviously knows. Accept words the learner met out of curiosity too, even when they are useless for
what the learner needs the language for: usefulness only decides what comes first. **Reject**
everything else, always with a reason.

For an accepted word write:

- `word`: in the form the profile asks for. {items}
- `native`: the translation into {native_language} that a speaker would use here.
- `usefulness`: 1 if the learner needs it most for what they use the language for, 2 if it is
  useful, 3 if it is mainly curiosity.
- `kind`: `word`, `phrase` or `multiword_verb`, as the profile says.
- `sentence`: a new natural sentence with the word replaced by `_____`. The word itself must not
  appear anywhere else in it, and the sentence must make the word the only fitting answer. Write
  `null` when no fair sentence exists.

Only JSON, no text around it:

```json
{ "verdicts": [
  { "key": "atasco", "verdict": "accept", "word": "el atasco", "native": "traffic jam",
    "usefulness": 2, "kind": "word", "sentence": "Llegamos tarde porque había un _____ enorme en la autopista." },
  { "key": "playa", "verdict": "reject", "reason": "A1 core word" }
] }
```
