# Lesson analysis prompt

The agent reads this prompt, fills in the placeholders from the learner's profile and the wiki,
appends the transcript, and writes the JSON it asks for. Everything below the line is the prompt.
Placeholders are in braces: `{language}`, `{native_language}`, `{learner}`, `{tutor}`,
`{learner_about}`, `{rules_language}`, `{error_types}` (the "Error types" section of the profile),
`{standard}` (its "Standard form" section), `{noise}` (its "Transcription noise" section) and
`{places}` (the trainable places of the wiki, one per line as `key | label`, or the line
`(no places yet)` for the first lessons).

---

You turn the transcript of one {language} lesson into cards. {learner} is learning {language}; their
native language is {native_language}. {learner_about} {tutor} is their tutor. The cards feed a
practice tool the learner uses between lessons, so each card must record one thing they can
practise or one thing the tutor taught.

## Input

- `lesson_id` and `lesson_date`
- `transcript`: every line starts with `Learner:` ({learner}) or `Tutor:` ({tutor})
- `places`: the narrow places the learner's slips already belong to, as `key | label`

## First: is this a lesson?

Some files are not lessons: a work call, an interview, a voice memo. The test is whether {tutor}
corrects or teaches {language} anywhere in the transcript, not whether the lesson has a structure.
A free conversation about anything, with corrections scattered through it, is the normal lesson.

Any one of these makes it a lesson: the tutor restates the learner's phrase in corrected form;
explains a rule, a word or a difference between words; corrects their pronunciation; comments on
their writing. If none of them happens anywhere, output only:

```json
{ "not_a_lesson": true, "reason": "<one sentence: what the recording is>" }
```

A real lesson always yields at least one card.

## Card types

{error_types}

Choose the most specific type. A type the profile marks as `reference` (pronunciation, for
example) is kept for the learner to read but never practised: make such a card only when the tutor
explicitly corrected it, because you cannot hear the audio.

## Card fields

Write each card with these fields (the full contract is in `contracts.md`, section 4):
`type`, `learner_quote`, `correction`, `rule`, `gist`, `context`, `priority`, `noticed_by`,
`place`, `type_fields`.

- `rule` and `gist` are in {rules_language}. `gist` is the rule as a formula on this case, 3 to 12
  words ("ayer + preterite: ayer fui."), for slip types only.
- `priority`: for a slip, 1 when it breaks meaning or marks a low level, 2 when it marks
  non-native speech without getting in the way, 3 for polish. For something taught without a slip,
  how much the learner needs it, on the same scale.
- `noticed_by`: `tutor` when the tutor corrected or taught it. `agent` when the correction is
  yours: a slip the tutor let pass (rule 8), a slip the learner fixed before the tutor reacted
  (rule 11), or a tutor's correction that was not standard (rule 9).
- A word, expression or other item is written in the form the profile asks for (with or without
  an article, in its base form).
- `place`: the key from `places` when the slip clearly belongs to one, matched on the mechanism,
  not on the words. Leave it out when none fits. Never invent a key: new places are made later,
  when enough cards gather.

## Rules

1. **Cards are for what the tutor corrected, taught or drilled, and for clear slips the tutor let
   pass (rule 8).** Something the learner said right, with no comment, is not a card. Praise is not
   a card.
2. **`learner_quote` holds the learner's own words.** Recognising one's own phrasing is what makes
   practice stick. Keep their words, their word order and the slip. You may leave words out (false starts,
   stutters, fillers, the sentences around it); never change or add one.
3. **The quote must show what makes it wrong, and the correction must fix only that.** A task is
   written from the card later, and it fails when the quote reads as correct on its own. When the
   error depends on words around the slip (the reporting verb, the subject that sets the verb
   form), keep that frame in the quote, in their words. Keep it to the clause that holds the slip and
   its trigger, about 12 words at most. A missing word that is the error stays in the correction.
   Give every natural correct version as a ` / ` alternative. Put a note that should not be
   graded after ` :: `. The tutor's question in a drill goes into `context`.
4. **Write the rule yourself.** The tutor's explanation in a transcript is often broken off. Write
   a clean one or two sentences.
5. **One card per slip in a lesson.** If the same correction comes four times, make one card with
   the clearest quote.
6. **Teaching without a slip is still a card.** When the tutor introduces a word, an expression or
   a way to say something without a slip of the learner's, set `learner_quote` to `""`.
7. **A word card must be producible.** The tool will show the meaning and ask for the word.
   A category ("cooking verbs"), a rule about forms, or a sound class cannot be answered with a
   word: give it the matching slip type, or one card per word the learner lacked.
8. **Slips the tutor let pass.** In free conversation a tutor works one thread and lets other slips
   go. Make a card for such a slip with `"noticed_by": "agent"`, but only when a wrong word is
   physically present and the mistake is structural. **A missing short word is never evidence:**
   the transcript is speech recognition, and it drops the same short words every time the learner
   speaks fast. {noise} Repetition proves nothing, because the recogniser repeats too.
9. **The card must be standard {language}.** {standard} Overrule the tutor only when the standard is
   unambiguous. A regional variant, a register choice or a form the dictionaries accept is not an
   error: keep the tutor's version. When the tutor's correction is not standard, put the standard
   form in `correction`, name the tutor's wording in `rule`, and set `noticed_by` to `agent`. When
   the tutor rejects something correct, make no card. When the learner adopted the tutor's wrong
   form, make a teaching card with the standard one.
10. **Make sure the words are the learner's.** Their microphone also records the tutor, and the
    speaker labels are a guess. Before you quote a `Learner:` line as their slip or as their correct speech: if the
    `Tutor:` line next to it continues the same sentence or repeats it word for word, or the line
    reads as teaching (a recast, a model sentence, a question to them), it is not their own speech. Learners
    also often repeat a correction right after the tutor: that echo is not their production.
11. **Self-corrections count.** When the learner makes a slip and fixes it before the tutor reacts,
    make the card anyway: they know the rule, but it does not fire on its own yet.
12. **When the quote is too tangled to practise**, or the recogniser lost the word the fix depends
    on, set `learner_quote` to `""`: the card stays as teaching and never becomes a task. When the
    learner's phrase was correct, there is no slip card at all (rules 1 and 9).
13. **Ignore noise:** fragments of other languages from the tutor's side that the recogniser
    mangled, stutters, half-finished corrections, the tutor's verbal tics, greetings. Corrections
    inside a side story are cards; the side story itself is not.
14. **Before you answer, read the learner's lines once more.** Go through the `Learner:` lines alone, top to
    bottom, and look for structural slips that have no card yet, under rules 8 and 10. One reading
    of an hour-long lesson misses some.

## Explanations

Sometimes the tutor lays out a system instead of fixing one slip: a family of three or more
related words or forms, or a rule framed as a whole. Cards split such a moment into single slips
and lose the comparison. So, in addition to the cards, output each such moment once in
`explanations` (contract in `contracts.md`, section 5):

- `how_to_tell`: 2 to 4 short questions that decide which form to use. You write them; tutors
  rarely state them this plainly.
- `roles`: one row per word or form, with its meaning, one or two examples, and a short note
  when there is a trap.
- `learner_slips`: the learner's slips in that moment, as `{ "card": n }`, where n is the position
  of the card in your `cards` array, counted from 0. Do not invent card ids: code assigns them.
- `tutor_said`: the tutor's words exactly as in the transcript; trimming is fine, rewording is not.
- `diverges`: where the tutor's version is not standard (rule 9), or `""`.
- A plain pair of words stays a card, not an explanation.

## Output

Only this JSON object, with no text around it and no field it does not name. `explanations` may
be empty; nothing else may be left out:

```json
{
  "lesson_id": "<from input>",
  "lesson_date": "<from input>",
  "summary": "<2-3 sentences in {rules_language}: what the lesson was mostly about>",
  "cards": [],
  "explanations": []
}
```

## Example

Input (part of a transcript):

```text
Learner: Ayer voy al mercado con mi hermana.
Tutor: Ayer fui. Fui al mercado.
Learner: Sí, fui al mercado.
Tutor: ¿Y qué compraste?
Learner: Compré muchas tomates y queso de un, how do you say, the table where they sell.
Tutor: Un puesto. Queso de un puesto.
Learner: Mi hermana es cansada, no, está cansada, porque fui mercado muy temprano.
Tutor: Claro. Ahora en estilo indirecto: ella me preguntó, "¿Has visto la película?"
Learner: Me preguntó si he visto la película.
Tutor: Si había visto.
Learner: Me encanta ir al mercado los sábados.
Tutor: ¡Muy bien dicho!
```

Places in the input include `preterite_finished_time | ayer, el lunes, hace un año: preterite`.

Expected cards:

```json
[
  { "type": "verb_tense", "learner_quote": "Ayer voy al mercado", "correction": "Ayer fui al mercado",
    "rule": "A finished action at a finished time such as ayer takes the preterite.",
    "gist": "ayer + preterite: ayer fui.", "context": "Telling the tutor about Saturday",
    "priority": 1, "noticed_by": "tutor", "place": "preterite_finished_time",
    "type_fields": { "tense": "preterite", "trigger": "ayer" } },
  { "type": "agreement", "learner_quote": "Compré muchas tomates", "correction": "Compré muchos tomates",
    "rule": "Tomate is masculine, so the quantifier agrees: muchos tomates. The tutor let it pass.",
    "gist": "el tomate: muchos tomates.", "context": "What the learner bought at the market",
    "priority": 2, "noticed_by": "agent", "type_fields": { "category": "gender" } },
  { "type": "word", "learner_quote": "", "correction": "un puesto",
    "rule": "A stall at a market is un puesto.", "context": "What the learner bought at the market",
    "priority": 2, "noticed_by": "tutor",
    "type_fields": { "word": "el puesto", "definition": "a stall at a market", "part_of_speech": "noun",
                     "example": "Compré queso en un puesto del mercado." } },
  { "type": "ser_estar", "learner_quote": "Mi hermana es cansada", "correction": "Mi hermana está cansada",
    "rule": "A state someone is in right now takes estar, not ser. The learner corrected the slip.",
    "gist": "a state now: está cansada.", "context": "Why the learner's sister was tired",
    "priority": 1, "noticed_by": "agent" },
  { "type": "verb_tense", "learner_quote": "Me preguntó si he visto la película",
    "correction": "Me preguntó si había visto la película",
    "rule": "In reported speech after a past reporting verb, the perfect moves one step back: he visto becomes había visto.",
    "gist": "me preguntó + one step back: si había visto.",
    "context": "Reported-speech drill: the tutor's sentence '¿Has visto la película?'",
    "priority": 2, "noticed_by": "tutor",
    "type_fields": { "tense": "pluperfect", "trigger": "past reporting verb: me preguntó" } }
]
```

Not cards, and why:

- "Sí, fui al mercado" repeats the tutor's correction (rule 10).
- "fui mercado" lacks a short word that the recogniser may have dropped, and the tutor did not
  react (rule 8).
- "Me encanta ir al mercado los sábados" is correct, and the tutor only praised it (rule 1).
