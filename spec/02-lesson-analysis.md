# 02. Lesson analysis

A lesson becomes cards: a record of each moment the tutor corrected, taught or drilled something,
and of clear slips the tutor let pass. Everything the learner practises later starts here.

## Input and output

- **In:** one transcript (`contracts.md`, section 1), the learner's profile, and the trainable
  places of the wiki (`spec/08-wiki.md`). For the first lessons there are no places yet.
- **Out:** a lesson record (section 2) and, for a real lesson, its cards (section 4) and
  explanations (section 5). The model's own output is the lesson analysis result (section 3).

## Steps

| Step | Who | What |
|---|---|---|
| 1. Pick up | code | every transcript file without a lesson record; a file with one side missing gets status `half`, a file with no labelled line `unreadable`, and both go into the daily report |
| 2. Prepare | code | fills the placeholders of `prompts/lesson-analysis.md` from the profile and the places, adds the input block (`lesson_id`, `lesson_date`, `places`, `transcript`) and writes it all to one request file |
| 3. Analyse | model | the agent reads the request file and writes the result JSON to an answer file |
| 4. Check | code | the checks below; on a failure, code writes the list of errors next to the request and the model writes the whole result again; after `ANALYSIS_TRIES` failures the lesson gets status `failed` and the errors go into the daily report |
| 5. Store | code | writes the lesson record; for a lesson, gives each card and explanation its id and stores them |
| 6. Pass on | code | nothing is sent anywhere: the next stages of the daily run read the new cards from the store (see routing below) |

The model runs inside the agent's own session, so no separate paid API is needed. The request and
answer files are the whole interface between code and model.

A lesson is analysed once. Its cards are never deleted or renumbered, because tasks, answers,
places and words point at them (`contracts.md`, section 4).

## Checks by code

A result is stored only when all of these hold. Checks marked (new) are not in the author's own
build yet; there the agent follows the same rules by instruction.

1. It parses as the contract (section 3): a lesson object with exactly its five fields, or a
   refusal with exactly its two. A surrounding code fence is removed first.
2. `lesson_id` and `lesson_date` equal the input.
3. A lesson has at least one card.
4. Every card has every field the model must write (section 4), and no other.
5. Every `type` is one of the profile's error types, and `type_fields` holds only the fields the
   profile defines for that type.
6. `priority` is 1, 2 or 3; `noticed_by` is `tutor` or `agent`.
7. Every `place` is a key of the list it was given (new).
8. Every position in an explanation's `learner_slips` is a card of the same result (new).
9. Every `learner_quote` that is not `""` is found in the learner's lines (new). Compare in lower
   case with punctuation removed, letters and accents kept. The quote's words must appear in the
   same order, others may come between them, within one learner line or within that line and the
   learner's next line (a short tutor line such as "mm-hm" may stand between the two).
10. Every `tutor_said` line is found in the tutor's lines as one unbroken run of words, compared the
    same way (new). Trimming is allowed; leaving words out in the middle is not.

What code cannot check stays with the model, by the rules of the prompt: whether a learner line is
really the learner's speech and not an echo of the tutor, whether a slip is real, whether the
correction is standard. Checks 9 and 10 only catch quotes that were changed or invented.

Limits the model follows but code does not enforce: `QUOTE_MAX_WORDS`, `GIST_WORDS`,
`CONTEXT_WORDS`, `HOW_TO_TELL` and `EXPLANATION_MIN_FORMS` in `parameters.md`.

## Routing: where the cards go

The error types are language-specific, so they live in the profile (`profiles/TEMPLATE.md`). Each
type has a **role**:

| Role | Meaning | Card with a learner quote | Card with `""` |
|---|---|---|---|
| `slip` | a grammar or usage mistake | task writing (`spec/03-tasks-and-checks.md`) | wiki only |
| `item` | one item: a word, an expression, a multi-word verb, a collocation | task writing | word intake (`spec/07-words.md`) |
| `reference` | kept for the learner to read, never practised (pronunciation) | wiki only | wiki only |

- Every slip card also goes to the wiki for placement (`spec/08-wiki.md`), and every explanation to
  the page of the place it explains.
- A card noticed by the agent is routed like any other, unless its type says
  `agent_noticed: library`. A word swap or an inexact expression the tutor let pass is a gap in
  knowing words, not a slip: the sentence is grammatical, so a task gives the learner nothing to
  look for. In the author's build such tasks were opened for the answer every time and were taken
  out of practice.
- A card of a type with `tasks: never` gets no task, with or without a quote.
- A card whose type is in the profile's `practice_exclude` gets no task. It is still a card, and it
  still goes to the wiki.
- Word intake decides whether a candidate enters the word deck and fills what a card cannot give:
  the translation, the usefulness, the gap sentence (`spec/07-words.md`).

The profile also gives the prompt its "Standard form" section (which dictionaries decide what is
standard), its "Transcription noise" section (which short words the recogniser drops, which other
languages leak in from the tutor's side), and the form in which items are written (with or
without an article, the base form).

## The learner's part

- The daily report lists every lesson that was not analysed and why: `not_a_lesson` with the
  model's reason, `half`, `unreadable`, `failed`.
- Only the learner can ask for such a file to be analysed again, for example a lesson the model
  took for a work call. The agent then analyses it with the learner's note added to the request.
- A card that turns out wrong (a wrong quote, a wrong correction) is fixed by hand with the
  learner's yes, never by analysing the lesson again.

## Why it works this way

- **The learner's own words.** Recognising one's own phrasing is what makes a task stick, and it
  keeps practice personal. Generated scenarios felt artificial in use; real slips did not.
- **A card is a record, not a task.** In the author's first weeks, half of the "wrong" verdicts
  came from cards used directly as exam items: a quote that read as correct on its own, or a key
  that held the tutor's whole rephrasing. Since then a card only records; a task is written from
  it and checked (`spec/03-tasks-and-checks.md`).
- **The model finds, code checks.** Finding corrections in a messy transcript needs judgment.
  Checking that a quote really comes from the transcript needs none, so code does it every time.
- **Missing short words are not evidence.** Speech recognition drops unstressed short words the
  same way every time, so a "missing" word may never have been missing. A slip is noticed only
  when a wrong word is physically there.
- **The tutor is not always standard.** Tutors teach their own variety and sometimes a form the
  dictionaries do not back. The card carries the standard form and names the tutor's version.
- **Analysed once.** Everything downstream points at card ids. Re-analysing a lesson would make
  new cards for old slips and orphan the answers given to the old ones.

## Ready when

`acceptance/lessons/` holds invented lessons. For each expected card it gives the type and the
words its quote must contain (the slip and its trigger), and it lists the lines that must not
become cards. The stage is ready when, for lesson 1:

- every expected card is found: same type, and a quote that contains the listed words;
- no card is made for a line listed as "not a card";
- a broken result is refused by the checks: a quote changed by one word, an unknown type, a
  `lesson_id` that differs from the input, an explanation that points past the end of `cards`.
