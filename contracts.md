# Contracts

Every piece of data that passes from one part of Get Fluent to another. Build these first: each
later stage of `SPEC.md` reads or writes them. Storage is your choice (files, SQLite, a document
store); the fields and their meaning are not.

All examples are invented. The learner in them speaks English and learns Spanish.

Conventions:

- Dates are `YYYY-MM-DD` in the learner's time zone. Times are ISO 8601 with an offset.
- **The learner's day** of an answer is the local date of its `at`. Progress ("the first answer of
  a day", "due") always uses it. The page's practice day (section 8) only decides which part of
  the plan the page shows.
- Every record the page writes to the store has an `id`, unique and given by the page or the
  store. The daily run uses it to fold each record in once.
- A **key** names a practice item across the system: `task:<task id>` or `word:<word key>`.
- Fields marked *optional* may be absent. Every other field is required.
- Numbers that tune behaviour are not here: they are in `parameters.md`.

The contracts of the wiki (places and pages) and of the teacher (path, round request and answer)
are summarised here and specified in full in `spec/08-wiki.md` and `spec/09-teacher.md`.

---

## 1. Transcript

One text file per lesson. Every line starts with who is speaking: `Learner:` or `Tutor:`. A
timestamp in brackets before the speaker is allowed and ignored.

```text
[00:12:04] Learner: Ayer voy al mercado con mi hermana.
[00:12:07] Tutor: Ayer fui. Fui al mercado.
[00:12:09] Learner: Ayer fui al mercado con mi hermana.
```

- The file name is the lesson id: `2027-01-11.txt` gives lesson id `2027-01-11`, and
  `2027-01-11-2.txt`, a second lesson that day, gives `2027-01-11-2`. The first ten characters are
  the lesson date, whenever the file arrives.
- A line without a label continues the line before it. Blank lines are ignored. A file with no
  labelled line at all is unreadable: it is reported, not analysed.
- A transcript in which one side has no line at all is half a lesson (one audio channel was lost).
  It is not analysed; the daily report tells the learner.
- Speaker labels come from the recorder and can be wrong: the learner's microphone also picks up
  the tutor. `prompts/lesson-analysis.md` says how to handle that.
- A **turn** is one labelled line, numbered from 1 in the file. A source cites a turn as
  `<lesson_id>#<turn>`, for example `2027-01-11#3`.

## 2. Lesson

The record of one transcript and what became of it. Code writes it; it is how the system knows
which files are done.

```json
{ "id": "2027-01-11", "date": "2027-01-11", "file": "2027-01-11.txt",
  "status": "analysed", "reason": "", "summary": "Mostly past tenses while telling a weekend story.",
  "analysed_at": "2027-01-11T13:05+01:00" }
```

`status` is `analysed`, `not_a_lesson` (with the model's `reason`), `half` (one side missing),
`unreadable`, or `failed` (the result failed its checks twice; `reason` holds the errors). A
lesson is analysed once. Only the learner can ask for a file with another status to be analysed
again, for example a recording the model wrongly took for something else.

## 3. Lesson analysis result

What the model returns for one transcript (`spec/02-lesson-analysis.md`), as bare JSON (code
removes a surrounding code fence if there is one). Either a lesson:

```json
{
  "lesson_id": "2027-01-11",
  "lesson_date": "2027-01-11",
  "summary": "Mostly past tenses while telling a weekend story. Two ser/estar slips. New words about the market.",
  "cards": [ { "...": "see 4. Card" } ],
  "explanations": [ { "...": "see 5. Explanation" } ]
}
```

or a refusal, when the transcript is not a lesson with this tutor:

```json
{ "not_a_lesson": true, "reason": "A work call about a product launch; no language is taught." }
```

All five fields are required; `explanations` may be empty. `lesson_id` and `lesson_date` must
equal the input. A field the contract does not name is an error. A real lesson always yields at
least one card.

## 4. Card

A record of one moment in a lesson: the learner's words, the tutor's correction, the rule. A card
is a record, not a task: the learner never answers a card directly (see 7. Task).

```json
{
  "id": "2027-01-11/3",
  "lesson_id": "2027-01-11",
  "type": "verb_tense",
  "learner_quote": "Ayer voy al mercado",
  "correction": "Ayer fui al mercado",
  "rule": "A finished action at a finished time (ayer) takes the preterite: fui, not voy.",
  "gist": "ayer + preterite: ayer fui.",
  "context": "Telling the tutor about Saturday",
  "priority": 1,
  "noticed_by": "tutor",
  "place": "preterite_finished_time",
  "type_fields": { "tense": "preterite", "trigger": "ayer" }
}
```

| Field | Meaning |
|---|---|
| `id` | `<lesson_id>/<n>`, n counted from 1 in the order of the model's `cards`; set by code; never reused |
| `lesson_id` | set by code |
| `type` | one of the error types of the language profile (`profiles/`) |
| `learner_quote` | the learner's own words that hold the slip and what makes it wrong; words may be left out, never changed or added; `""` when the tutor taught something without a slip |
| `correction` | the corrected words; alternatives separated by ` / `; text after ` :: ` is a note shown after the answer and never graded |
| `rule` | the rule in one or two clean sentences, in the rules language of the profile |
| `gist` | *optional*: the rule as a short formula built on this case, 3 to 12 words; for slip types only |
| `context` | what the conversation was about, 5 to 10 words |
| `priority` | for a slip: 1 breaks meaning or marks a low level, 2 marks non-native speech, 3 polish; for something taught: how much the learner needs it, on the same scale |
| `noticed_by` | `tutor` when the tutor corrected or taught it; `agent` when the correction comes from the model: a slip the tutor let pass, a slip the learner fixed before the tutor reacted, or a tutor's correction that was not standard |
| `place` | *optional*: the narrow place the model suggests for the slip, from the list it was given; the wiki step confirms or changes it (`spec/08-wiki.md`) |
| `type_fields` | *optional*: fields the profile defines for this type |

The model writes every field except `id` and `lesson_id`. A card is never deleted, renumbered or
rewritten by an analysis: tasks, answers, places and words point at card ids. A card found wrong
later is fixed by hand, with the learner's yes, and the fix is noted in the daily report.

## 5. Explanation

A moment when the tutor laid out a system rather than fixed one slip: a family of three or more
related words or forms, or a rule the tutor frames as a whole (ser and estar, reported speech,
word order). A plain pair of words with no system around it stays a card. An explanation becomes
part of a wiki page (`spec/08-wiki.md`).

```json
{
  "title": "ser · estar",
  "kind": "grammar",
  "words": ["ser", "estar"],
  "how_to_tell": [
    { "q": "Is it what the thing is, or how it is right now?", "a": "what it is: ser; how it is now: estar" },
    { "q": "Is it where something is?", "a": "estar, except for where an event takes place: ser" }
  ],
  "roles": [
    { "word": "ser", "meaning": "identity, origin, what something is made of", "examples": ["Es médica."], "note": "" },
    { "word": "estar", "meaning": "a state or a location", "examples": ["Estoy cansado."], "note": "lleno and vacío take estar" }
  ],
  "learner_slips": [ { "card": 3 } ],
  "tutor_said": ["Estar is for how you are, ser for who you are."],
  "diverges": ""
}
```

- `kind` is `grammar` for a rule and absent for a family of words.
- `learner_slips` points to cards of the same result by their position in `cards`, counted from
  0. When code stores the explanation it gives it the id `<lesson_id>/x<n>` (n from 1) and turns
  each position into `{ "card_id": "<card id>" }`.
- `tutor_said` holds the tutor's words exactly as in the transcript (trimming allowed, rewording
  not).
- `diverges` names where the tutor's version is not standard, or is `""`.

## 6. Place and page (summary)

A **place** is one narrow decision that goes wrong for one reason ("preterite after a finished
time"), small enough that ten different sentences can practise it. A **page** is a broad topic
that holds several places. The teacher chooses what to practise by place.

```json
{ "key": "preterite_finished_time", "page": "past_tenses",
  "title": "Preterite after a finished time", "label": "ayer, el lunes, hace un año: preterite",
  "about": "A finished action at a finished time takes the preterite, not the imperfect.",
  "trainable": true, "no_gap": false, "aliases": ["preterite", "pretérito indefinido"], "old_keys": [],
  "cards": ["2027-01-11/3"] }
```

Keys are ASCII and never change. Full rules: `spec/08-wiki.md`.

## 7. Task

What the learner answers on the practice page. One task is built from one card (the learner's own
phrase) or written by the model for a place (a new phrase). A task must be answerable from the
screen alone.

```json
{
  "id": "2027-01-11/3",
  "type": "fix",
  "place": "preterite_finished_time",
  "by": "learner",
  "said": "Ayer voy al mercado con mi hermana.",
  "context": "Telling the tutor about Saturday",
  "accept": ["Ayer fui al mercado con mi hermana."],
  "hint": "a finished time: not the present",
  "point": "ayer + preterite: ayer fui.",
  "why": "A finished action at a finished time takes the preterite.",
  "pass": ["Ayer fui al mercado"],
  "fail": ["Ayer voy al mercado"]
}
```

| Field | Meaning |
|---|---|
| `id` | the card id for a task from a card; `m<n>` for a phrase the model wrote |
| `type` | `fix`: find and fix the one slip. `transform`: change the tutor's drill sentence after `frame`. `gap`: fill the blank. `say`: say a thought given in the native language |
| `place` | the place it practises, or absent while its card has none |
| `card_id` | *optional*: for a model task built on one of the learner's cards, that card |
| `by` | `learner` (the learner's own phrase from a lesson) or `model`; set by code from where the task came from |
| `said` | what the screen shows: for `fix`, a sentence with exactly one slip; for `transform`, the tutor's sentence; for `gap`, the sentence with one `_____` and, when the blank hides a content word, its base form in brackets right after it (`Ayer _____ (ir) al mercado.`); absent for `say` |
| `native` | `say` only: the thought in the learner's native language |
| `wrong` | `say` only: known wrong answers, each `{ "text", "place", "why" }`. One of the task's own place gives Not yet with its `why`; one of another place gives Almost. An answer that matches neither `accept` nor `wrong` is `not_sure` |
| `frame` | `transform` only: the start of the answer (`Me preguntó`) |
| `context` | *optional*: one line that sets the scene |
| `accept` | every correct answer, in full; for `transform`, the rest of the answer after `frame` |
| `hint` | the rule for the second try, never the answer: no word that the fix adds, in any form |
| `point` | the rule in one line, shown after the answer; may contain the fix |
| `why` | *optional*: one or two plain sentences, shown on request |
| `tutor` | *optional*: the tutor's own wording when it is not in `accept` |
| `pass` | *optional*: answers that must be graded Perfect, including the corrected part alone; for `fix`, 2 or 3 |
| `fail` | *optional*: answers that must be graded Not yet, such as the slip kept inside a longer answer |
| `skip` | instead of everything above: why no fair task exists for this card |
| `reviewed` | *optional*: the blind review's verdict and a fingerprint of what it saw (`spec/03-tasks-and-checks.md`) |

A task reaches the learner only after the checks of `spec/03-tasks-and-checks.md`.

_How the teacher asks for `gap` and `say` phrases is in `spec/09-teacher.md`._

## 8. Day plan

What the daily run publishes for the page: today and a few reserve days, for the days when the
daily run does not happen. The page works offline from it.

```json
{
  "built": "2027-01-12T13:20+01:00",
  "days": [
    {
      "day": "2027-01-12",
      "rounds": [
        { "id": "r-2027-01-12-1", "spare": false, "tasks": [ { "...": "a task as in 7, plus key" } ], "words": [ { "...": "see 13" } ] },
        { "id": "r-2027-01-12-3", "spare": true,  "tasks": [], "words": [] }
      ],
      "extra_words": [ { "...": "see 13" } ],
      "check": null
    }
  ],
  "path": { "...": "the teacher's path of every place, for the page's My path view (spec/09)" },
  "words": [ { "key": "mercado", "word": "el mercado", "native": "market", "box": 2, "starred": false, "hidden": false } ]
}
```

- A round holds the tasks and words of one sitting (`parameters.md`: round size). Its `id` is
  `r-<day>-<n>`; an answer's `round` names it, and a spare round with no answer is "never opened". Each task entry
  is the task of section 7 plus its `key` and, for a task from a lesson, `lesson_date`, which the
  page shows above it.
- `spare` rounds appear only when the learner asks for one more round.
- The page picks the day by the time since `built`: day 0 for the first 24 hours, day 1 for the
  next 24, and so on, never past the last day. So with a run at midday, that evening and the next
  morning are one practice day.
- `extra_words` are new words past the daily limit, for "Five new words" (`MORE_WORDS`).
- `check` is the monthly transfer check when one is due (`spec/11-measurement.md`), else `null`.
- `path` is a copy of the places' path at build time, with the model's decisions in force (hold,
  check days, check phrases); the page adds the day's answers to it.
- `words` is the learner's whole deck in short form, for the page's My words list.

## 9. Answer

One record per answer, written by the page to the store.

```json
{
  "id": "a-20270112-0931-07",
  "key": "task:2027-01-11/3",
  "kind": "task",
  "stage": null,
  "verdict": "not_yet",
  "accepted": false,
  "answer": "Ayer iba al mercado",
  "aided": false,
  "attempt": 1,
  "first_answer": null,
  "flipped": false,
  "round": "r-2027-01-12-1",
  "at": "2027-01-12T09:31:12+01:00",
  "v": 1
}
```

| Field | Meaning |
|---|---|
| `kind` | `task`, `word` or `check` |
| `stage` | words only: `intro`, `recall`, `use` (see 13) |
| `verdict` | `perfect`, `almost`, `not_yet`, `shown` (the learner asked for the answer), `skipped`, `seen` (a word introduction), `not_sure` (a `say` answer the page cannot judge); in the monthly check also `gave_up` ("I don't know"), and for judgments `said_correct`, `said_wrong` or `timeout` |
| `accepted` | whether it counts as right after any override |
| `answer` | what the learner typed or dictated, exactly |
| `aided` | a hint was used; a second try is always aided |
| `attempt` | 1, or 2 for the second try after Not yet |
| `first_answer` | on attempt 2: the answer of attempt 1 |
| `flipped` | the learner changed the verdict: "count it" on Almost, or "I knew it" on a word |
| `round` | the sitting the answer belongs to |
| `v` | contract version |

The daily run reads every new answer back and keeps all fields, the text of the answer included.
A `not_sure` answer waits for the agent's judgment in the next daily run (`spec/09-teacher.md`).

## 10. Report

The learner says a task is unfair from its answer screen. The answer on that screen does not count,
and the task rests until the report is settled.

```json
{ "id": "rep-20270112-093240", "key": "task:2027-01-11/3", "reason": "also_right", "note": "",
  "answer": "Ayer fui al mercado con ella", "verdict": "not_yet",
  "at": "2027-01-12T09:32:40+01:00", "v": 1 }
```

`reason` is one of `also_right` (my answer is right too), `unclear` (unclear what to fix),
`no_error` (there is no mistake), `other` (with `note`). The daily run settles it (`spec/03-tasks-and-checks.md`) and records
`{ "decision": "fixed" | "skipped" | "kept", "why": "...", "second": "agree" | "disagree" | null,
"learner_call": "me" | "grader" | null, "at": "..." }`. A settled case becomes a grader case.

## 11. Word marks and added words

The learner hides or stars a word, or adds one, on the page. Only words can be hidden; a task the
learner finds unfair is reported instead (section 10).

```json
{ "id": "mark-20270112-094000", "key": "word:mercado", "mark": "hidden", "on": true, "at": "2027-01-12T09:40:00+01:00", "v": 1 }
{ "id": "mark-20270112-094100", "key": "word:mercado", "mark": "starred", "on": true, "at": "2027-01-12T09:41:00+01:00", "v": 1 }
{ "id": "add-20270112-094500", "added": "la feria", "native": "fair", "kind": "word", "at": "2027-01-12T09:45:00+01:00", "v": 1 }
```

`mark` is `hidden` or `starred`; a later record with `"on": false` undoes it. The daily run
folds the marks into word progress and the added words into the deck (`spec/07-words.md`).

## 12. Word

One entry of the learner's word deck.

```json
{
  "key": "mercado",
  "word": "el mercado",
  "kind": "word",
  "part_of_speech": "noun",
  "definition": "a place where people buy food and goods from stalls",
  "native": "market",
  "tutor_quote": "Vamos al mercado los sábados.",
  "sentence": "Los sábados compramos fruta en _____.",
  "usefulness": 1,
  "frequent": true,
  "starred": false,
  "custom": false,
  "seen_in": [ { "lesson_id": "2027-01-11", "card_id": "2027-01-11/9", "context": "Weekend shopping" } ]
}
```

| Field | Meaning |
|---|---|
| `key` | the word in lower case, without notes in brackets and without the leading words the profile strips |
| `kind` | `word`, `phrase` or `multiword_verb`; the profile's "Items" section says which error type gives `multiword_verb`, or that the language has none |
| `native` | the translation into the learner's native language; recall asks for the word from it |
| `tutor_quote` | the tutor's sentence with the word, as said |
| `sentence` | a sentence with the word blanked out, for the use stage; absent when none is fit |
| `usefulness` | 1 to 3: 1 means the learner needs it most for what they use the language for |
| `frequent` | whether the word is common in the language (the profile names the frequency source) |
| `starred` | the learner marked it to come first |
| `custom` | the learner added it |

A word enters the deck only with a written intake verdict (`spec/07-words.md`).

## 13. Word progress and word on the page

```json
{ "key": "mercado", "box": 2, "due": "2027-01-14", "gap": 2, "retry": false, "misses_in_row": 0,
  "answered_before": true, "rest_until": null, "hidden": false, "starred": false, "entered": "2027-01-11" }
```

`box` is 0 to the long box (`parameters.md`); `gap` is the current gap in days (it grows in the
long box); `retry` is set after a miss, until the next counted answer; `answered_before` makes a
box 0 word a recall check instead of an introduction; `entered` is the day it left box 0. On the page a word item carries its key, `stage`
(`intro`, `recall` or `use`), the prompt it needs (`native` or the masked `definition` for recall,
`sentence` for use), every accepted spelling in `accept`, and the moves that each verdict would
make, so the page can say "back tomorrow" without asking anyone.

## 14. Task progress

Per phrase (a card with all its tasks, or a model phrase): how often it was shown, the last counted
answer and whether it was right, and `rest_until` after a report. The teacher's rules read it
(`spec/09-teacher.md`). A counted answer is the first answer to a phrase on a day; right means
accepted with no hint.

## 15. Profile

Everything that depends on the language, in one file per learner. Front-matter fields:

```yaml
learner_name: "Sam"
tutor_name: "Lucía"
language: "Spanish"
native_language: "English"
native_script: ""
rules_language: "English"
report_language: "English"
ui_language: "English"
learner_about: "B1. Uses Spanish with a partner's family and on trips."
practice_goal: "Say the past tenses right without stopping to think."
practice_exclude: []
excluded_fix_words: []
accents: count
ending_rule_in_fix: false
```

- `practice_exclude`: error types analysed but never practised.
- `excluded_fix_words`: a task whose fix only adds, removes or swaps these words never reaches
  practice.
- `accents`: `count` or `fold` (`spec/05-grader.md`, section 1).
- `ending_rule_in_fix`: whether a changed ending outside the fix makes a `fix` answer Almost.

The rest of the profile (error types, grading rules, keyboard guard, notes for task writers,
transcription noise) is described in `profiles/TEMPLATE.md`.

## 16. Daily report

What the daily run tells the learner, in the report language, short: lessons analysed and cards
made, new words, tasks written and dropped (by which check), reports settled, how the places moved,
anything skipped and why. Saved as `reports/<date>.md`.

## 17. Intake verdict

One per word candidate, kept for good: `{ "key": "mercado", "verdict": "accept" | "reject",
"reason": "...", "lesson_id": "...", "at": "..." }`. An accepted word also carries the fields the
agent wrote (`spec/07-words.md`).

## 18. Monthly check form

```json
{ "form": "2027-02", "due": "2027-02-01", "judgment_ms": 6000,
  "places": ["preterite_finished_time", "ser_estar_state"],
  "held": [ { "key": "check:2027-02/h1", "place": "preterite_finished_time", "card_id": "2027-01-11/3", "said": "...", "accept": ["..."] } ],
  "new": [ { "key": "check:2027-02/n1", "place": "...", "said": "...", "accept": ["..."] } ],
  "judgments": [ { "key": "check:2027-02/j1", "place": "...", "text": "...", "correct": true } ] }
```

The held-out cards of every form are listed in one set that code reads before it builds any task,
round or teacher phrase (`spec/11-measurement.md`). Answers to the check have `kind: "check"`.
