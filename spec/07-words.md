# 07. Words

The learner's word deck: words, expressions and multi-word verbs that came up in lessons, practised
by recall from the native language and then by use in a sentence. Each word sits in a box, and the
box decides when it comes back and how it is asked.

## Where words come from

1. **Lessons.** A card of an `item` type with no learner quote is a word the tutor taught
   (`spec/02-lesson-analysis.md`, routing): a word, an expression, a multi-word verb, a
   collocation.
2. **The learner.** A word added on the page (`spec/04-practice-page.md`, My words).

## Intake

A word candidate from a lesson enters the deck only with a written verdict. The agent writes it
during the daily run, with `prompts/word-intake.md`.

**Accept** a candidate when it is:

- a lexical unit, not a rule and not a form of a word;
- above the core vocabulary of the first levels (A1 to A2, or the profile's equivalent);
- one unit, not the name of a category ("cooking verbs");
- not a plain everyday compound the learner obviously knows.

Everything else gets `reject` with a reason. A word is never dropped silently: every verdict is
kept (`contracts.md`, section 17).

Accept words the learner met out of curiosity too, even when they are useless for what the learner
needs the language for. **Usefulness sorts the queue; it never filters the deck.**

For an accepted word the agent writes (`contracts.md`, section 12):

- `word`, in the form the profile asks for (with an article, a verb in its base form);
- `native`, the translation into the learner's native language;
- `usefulness`, 1 to 3, where 1 means the learner needs it most for what they use the language
  for;
- `kind`: `word`, `phrase` or `multiword_verb`;
- `sentence`, a sentence with the word blanked out as `_____`, for the use stage. The word itself
  must not appear in it. When the agent writes none, a sentence may be cut from the tutor's quote:
  6 to 30 words, no quotation marks, fewer than three commas, and no talk about the word itself.
  With neither, the use stage asks from the masked definition instead.

The definition comes from the card (`definition`, or `meaning` for an expression); the part of
speech too, when the card has one. The tutor's quote is the tutor's line of the transcript that the
card's correction stands in, taken by code. `frequent` comes from the profile's
frequency source (English in the author's build: a Zipf frequency of 3.5 or more).

**Duplicates.** Two candidates with the same key (lower case, notes in brackets removed, the
profile's leading words removed) are one word: the second adds its lesson to `seen_in`.

**Words the learner adds** skip the criteria: they are the learner's own choice. The agent fills
what is missing (definition, sentence, usefulness) and marks them `custom`.

## Boxes

| Box | How it is asked | Its gap |
|---|---|---|
| 0 | not started: an introduction if the learner never met the word, a recall check if they did | none: box 0 words are new |
| 1, 2 | **recall**: the translation is shown, the learner types the word; with no translation, the masked definition | box 1: 1 day; box 2: 2 days |
| 3, 4, 5 | **use**: the gap sentence; with no sentence, the masked definition | 4, 7 and 14 days |
| long | use, like boxes 3 to 5 | 30 days, then double the last gap each time, up to `LONG_BOX_MAX` |

A box's **gap** is how long a word waits in it: when a word enters a box, or is answered in it,
it is next due that many days after the day of the answer. Days are in `parameters.md`
(`WORD_BOX_DAYS`). A word is due on its due day and every day after it until it is answered.

A word is **met before** when the learner has answered it in practice before and it is not coming
back from rest.

## The rules of an answer

- **Only an answer to a due word moves it.** So the first answer of a day is the one that counts,
  wherever it was given; after it, the word is not due until its next day. A word that is not due
  still appears in a repeat round, "Go again" or a reserve day; such answers are practice and move
  nothing, misses included.
- **Right:** one box up; next due after the gap of the box it moves into.
- **Right with the First letter aid:** the word stays in its box; next due after the gap of that
  box. The letter did part of the recall.
- **Miss:** the word stays in its box (one slip should not undo weeks) and is asked again tomorrow.
  That next answer only puts the word back on its box's schedule: a right answer the day after
  seeing the solution does not move it up.
- **Three misses in a row** (`MISSES_TO_REST`), counting only answers to due words: the word goes
  back to box 0 and rests `WORD_REST_DAYS`, then starts again with an introduction. Any counted
  answer that is not a miss sets the count back to 0.
- **In the long box,** a miss is asked again tomorrow like any miss; the answer after it, or an
  aided answer, puts the word back on a 30-day gap.
- **A word met before, in box 0:** right goes to box 3, or box 2 when the word came from a lesson in
  the last `RECENT_LESSON_DAYS`; a miss or an aided answer goes to box 1.
- **An introduction** ("Got it") moves box 0 to box 1, due tomorrow.

Almost is decided by the learner on the page (Count it or Be strict), and a Not yet may be turned
into "I knew it" (`flipped`) for a typo the grader could not forgive. The answer counts as the
learner decided.

## A day's words

Each round has `ROUND_WORDS` words. The day's words are filled in this order:

1. **Due words**: starred ones first, then by usefulness (1, the most needed, first), then the
   longest overdue.
2. **New words** (from box 0): at least 1 and at most 5 a day (`NEW_PER_DAY`), counting new words
   already given on this day. Their order: a word coming back from rest; words from the last
   `FRESH_WORD_DAYS` of lessons; starred words; then the mix `NEW_QUOTA` (3 frequent, 1 rare, 1
   multi-word in 5 new words), held as an average over the last seven days: count every new word
   given in those days, the fresh and starred ones included, and pick next the kind furthest
   below its share. Without a frequency source, every word that is not multi-word counts as
   frequent. A language whose profile names no multi-word class gives that share to frequent
   words.
3. **Extra words**: `MORE_WORDS` more new words in the same order, offered only by "Five new
   words". They do not count toward the daily limit or the mix until they are answered.

The day's words fill the rounds in order: round 1 up to `ROUND_WORDS`, then round 2. Spare rounds
get words only when the regular rounds are full. Hidden words never come.

For each word the plan carries, besides the word itself: its stage, the prompt it needs, every
accepted spelling, and the line for each possible verdict ("Back tomorrow", "Next in 4 days"), so
the page can say where the word goes without asking anyone.

## Aids on the page

- **Meaning**: the translation. Free. Not on a card that already shows it.
- **Definition**: the definition with the word masked. Free. Not on a card that already shows it.
- **First letter**: the first letter of each word and the length. Marks the answer as aided.
- **I don't know**: appears only after an aid; shows the word and counts as a miss.

The grader for words is in `spec/05-grader.md`, section 6.

## Why it works this way

- **Recall from the native language** builds productive vocabulary, and multi-word chunks predict
  fluency, so the deck holds chunks and asks for them (`docs/research.md`).
- **Boxes a learner can read.** Expanding gaps are no better than equal ones in the studies; boxes
  stay because the learner can see where a word is. Every answer is kept, so a modern scheduler can
  be fitted later.
- **A miss does not demote.** The learner's rule: one slip should not undo weeks of right answers.
- **The letter aid does not promote.** It does part of the work.
- **Curiosity counts.** A word the learner wondered about is worth practising; usefulness only
  decides what comes first.

## Ready when

- An answer sequence from `acceptance/answers.md` moves each word through the boxes exactly as the
  table expects: right, right with the letter, miss, the day after a miss, three misses, a word met
  before.
- A day's words follow the order above, with at most `NEW_PER_DAY` new words and the quota held over
  seven days.
- A word added on the page appears in the deck after the next run, marked `custom`; a hidden word
  stops appearing and comes back after "Bring it back".
