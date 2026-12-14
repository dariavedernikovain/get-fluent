---
learner_name: "<the learner's first name>"
tutor_name: "<the tutor's first name>"
language: "<the language learned>"
native_language: "<the learner's native language>"
native_script: "<the Unicode range of the native language's letters, or empty when it uses the same alphabet>"
rules_language: "<the language of rules, hints and the one-line rule after an answer>"
report_language: "<the language of the daily report>"
ui_language: "<the language of the practice page>"
learner_about: "<one or two sentences: level, and what the learner uses the language for>"
practice_goal: "<in the learner's words: what they want practice to change>"
practice_exclude: []
excluded_fix_words: []
accents: count
ending_rule_in_fix: false
---

# Language profile: <language>

Everything in Get Fluent that depends on the language, or on this learner, lives in one profile.
At onboarding the agent writes the learner's own profile to `data/profile.md` in their folder,
starting from this template and the closest example in `profiles/`. The fields at the top are read
by code (`contracts.md`, section 15). The sections below are read by the agent and copied into the
prompts where `prompts/` says so. Every section is required unless it says otherwise.

## Error types

Copied into `prompts/lesson-analysis.md` as `{error_types}`. One subsection per type:

- its name in backticks, snake_case, never changed once cards use it;
- its **role**: `slip` (a grammar or usage mistake, practised as tasks), `item` (one item such as a
  word or an expression: a task when the learner got it wrong, a word candidate when the tutor
  taught it), or `reference` (kept for the learner to read, never practised, such as pronunciation);
- what it covers, and how to tell it from its neighbours;
- its `type_fields`, if any, with their allowed values;
- optional limits on practice: `tasks: never` (the type goes to the word deck or the library only,
  never to a task), or `agent_noticed: library` (when the agent found the slip and the tutor let it
  pass, the card stays in the library and gets no task);
- one or two examples, invented.

Start from the slips this language is known for among speakers of the learner's native language.
Add a closing note on what counts as priority 1 in this language.

## Items

How items are written in the deck and on cards: with or without an article, verbs in which form,
and which class counts as a multi-word verb (`kind: multiword_verb`), with the test for it.

## Standard form

Copied into the prompt as `{standard}`: which dictionaries and usage guides decide what is
standard, and which regional or register variants are not errors.

## Transcription noise

Copied into the prompt as `{noise}`: the short unstressed words speech recognition drops in this
language, and the other languages that tend to leak in from the tutor's side.

## Grading

The hooks of `spec/05-grader.md`. For each, the list or "none":

- **Expansions**: short forms written out, in the order they are applied.
- **Second reading**: short forms that can mean two things, and both readings.
- **Spelling variants**: pairs of spellings that count as the same word.
- **Accents**: `count` or `fold`, and why.
- **Leading words** dropped from word answers.
- **Words dropped in `say`** tasks.
- **Endings** for the ending rule.

Then a few grader cases in `grader-cases/<language>.md` that show each hook at work.

## Keyboard

The native script guard: which letters, typed by mistake with the native keyboard, block grading.
Empty when the native language uses the same alphabet.

## Fillers

Words the learner says that are not the slip ("well", "kind of"). A task keeps them in every
answer (`spec/03-tasks-and-checks.md`). Copied into `prompts/task-writing.md` as `{fillers}`.

## Notes for task writers

Copied into `prompts/task-writing.md` as `{task_notes}`: traps of this language when writing tasks,
such as a word right before a blank that gives the answer away, or a short form a key must write
out in full.

## Word frequency

*Optional.* The source that says whether a word is frequent, and the threshold. Without one, every
word that is not a multi-word verb counts as frequent.

## Word intake

The core level below which a word is not taken into the deck (A1 to A2 for most languages), and
any criterion this language needs on top of `spec/07-words.md`.

## Conversation topics

The topics the learner approved at onboarding, for the teacher's phrases (`spec/09-teacher.md`).
Copied into `prompts/task-writing.md` as `{topics}`.
