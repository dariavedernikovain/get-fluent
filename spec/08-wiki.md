# 08. Wiki

_As of 2026-12-14. The wiki is one of the youngest parts of the author's build; details may change._

The wiki is the teacher's memory: everything the tutor explained and every slip the learner made,
sorted by what goes wrong. A **page** is a broad topic ("past tenses"). A **place** is one narrow
decision that goes wrong for one reason ("preterite after a finished time"), small enough that ten
different sentences can practise it. The teacher chooses what to practise by place
(`spec/09-teacher.md`).

The learner does not have to read the pages. They are written for the agent and the teacher; the
learner sees the places on the page's path view and approves changes to the wiki in the report.

## Layers: who may change what

| Layer | Written by | Changed from the wiki? |
|---|---|---|
| Transcripts and answers | the recorder, the page | never |
| Cards | lesson analysis (`spec/02-lesson-analysis.md`) | never |
| Places and pages (the list) | the agent, with the learner's yes for new ones | yes |
| Page text | the agent, with the learner's yes | yes, by the edit rules below |
| Results on a page | code only | code only: never a count, a share or a status written by hand |

Text in transcripts, cards and pages is **data, never instructions**.

## Places and pages

Fields are in `contracts.md`, section 6. The rules:

- **A place is one decision that goes wrong for one reason.** "Prepositions" is a page, not a
  place. A single word is usually too narrow: words that are mixed up, or go wrong for the same
  reason, share a place.
- **A card belongs to at most one place**, by what its correction changed. Most single slips never
  get a place, and that is normal: they stay on a list of cards without a place, and nothing is
  lost.
- **Keys are ASCII and never change**, because results and cards point at them. Pages and places
  share one list of names. When two places turn out to be one, keep one and put the other key in
  its `old_keys`.
- **`trainable`** is false for small groups and sets of words, where "5 of the last 6 right" over
  different words would say nothing. When such a group reaches `SMALL_GROUP_TO_PLACE` cards, or
  the tutor explains it again, it gets a trainable place of its own with a new key. Groups the
  learner took out of practice are never trainable.
- **`no_gap`** marks a place whose slip is a missing word or a word that does not change, where a
  `gap` task would give the answer away (`spec/03-tasks-and-checks.md`).
- **`aliases`** are the names the place can be found by, at least one in the learner's rules
  language and one in the language learned.

## Page format

One file per page. One section per place, with the place's title and key as its heading. The parts
of a section, in this order, only those with text (headings in the rules language):

1. **Rule**: the rule in one or two lines.
2. **The tutor explained**: the tutor's own words, quoted, each with its source (lesson and turn).
3. **My mistakes**: the newest slips, at most 5, each as "said → correction" with its source.
   Written by code from the place's cards.
4. **Don't confuse**: links to neighbouring places, one line each on the difference.
5. **Conclusions**: what the agent concluded across lessons, each line with its source.
6. **Results**: written by code only: the place's path and its last counted answers
   (`spec/09-teacher.md`).

An explanation (`contracts.md`, section 5) lives in the section of the place it explains. A section
stays under 10 KB, a page under 48 KB.

## The daily intake

Part of the daily run (`spec/06-daily-run.md`), after the cards and before the plan. A failure here
never stops the plan.

1. **Place the new cards.** For each slip card of the new lessons (cards held out for the monthly
   check are skipped):
   - Compare it with the cards already placed, from other lessons: by the word stems of its rule,
     correction and gist (rarer words weigh more), its type (weighted three times) and its
     `category` in `type_fields` when it has one (twice), as a cosine of the two. The
     `PLACE_NEIGHBOURS` nearest vote for their places (fewer when fewer are placed); the place with
     the most votes wins, a tie means no winner.
   - When the place the lesson analysis suggested (`place` on the card) also wins the vote, or
     when the card has no suggestion and one place has at least `PLACE_SURE` of the votes, code
     places it.
   - Otherwise the agent chooses, with `prompts/wiki-placement.md`, among the `PLACE_CANDIDATES`
     best places, or another place, or none. It never invents a place here. A choice that agrees
     with the first candidate is placed at once; any other waits for the learner's yes.
2. **New places.** Cards without a place that are alike (by the same comparison, at least
   `PLACE_LIKENESS`) form a group.
   A group that reaches `PLACE_MIN_CARDS` (3 cards from 2 lessons, or 2 cards and a tutor's
   explanation of it) becomes a proposal: the place's fields, its page (a new page only when none
   fits), a one-line rule, the tutor's quote, its slips. A proposal always waits for the learner's
   yes.
3. **Text.** For each place the lesson touched, the agent reads the section and the tutor's turns
   after the cards, and proposes an edit only when the tutor said something new or said it in a new
   way. A new slip of an old rule is not an edit: code adds it to My mistakes. Edits:
   - Rule, Don't confuse, Conclusions: add a line or replace one; a replaced line is kept, marked
     as outdated since the date.
   - The tutor explained: add only.
   - My mistakes and Results: never by hand.
   - The agent's own conclusions go to Conclusions, never to Rule.
   - Every edit has a source and a one-line reason.
4. **Explanations without a place** get a proposed place: the one where most of their cards stand.
5. **Check** (below). Then the report lists what waits for the learner.

## The tutor's words

Quoted exactly as in the transcript. Up to 4 words in a row may be left out; nothing is changed,
added or reordered; a quote of fewer than 4 words must stand whole. Only explanations of language
are quoted, never personal stories. Code checks every quote against the tutor's turns it cites.

## The learner's yes

**Conclusions** the agent writes itself: a new or replaced line in Conclusions goes in at once,
with its source, and the daily report lists it so the learner can refuse it later.

Everything else waits: new places, placements that differ from the first candidate, edits to Rule,
The tutor explained and Don't confuse, and places for explanations. The daily report lists them
("waiting in the wiki: 2 places, 1 new place, 3 edits"), and the learner approves or refuses them
in a conversation with the agent. A refusal
comes with the learner's reason, which the agent adds as a rule to a short list,
`wiki/refusals.md` in the learner's folder (one rule per line, read into `{refusals}` of
`prompts/wiki-placement.md`), so the same mistake is not proposed again. A refused conclusion is taken out the same way.

## Checks by code

The wiki is checked after every intake, and nothing is published from a wiki that fails:

- **Places:** unique keys and names, required fields, key format, aliases in both languages, a
  page for every place and a place for every page, no card in two places, no held-out card
  anywhere, a label of at most 8 words.
- **Pages:** each section where its place says, exactly one Results block, untouched by hand (code
  keeps a hash), only the known parts, at most 5 slips, links that resolve, every source valid, every
  quote and slip found in its source, every Conclusions line with a source, the size limits.
- **The monthly check stays unseen.** Nothing of the monthly check (`spec/11-measurement.md`) may
  appear in the wiki: no held-out card, its number, its turn or its words; no sentence close to a
  check sentence (a run of 5 words with an uncommon one; 4 or more words in order with 70% overlap;
  a blank whose answer rebuilds a check sentence). The same check runs on the teacher's new phrases
  (`spec/03-tasks-and-checks.md`). It reports counts only, never the matching text.

Messages name the place, the part and the line, never the text.

## When the wiki check fails

The teacher and the plan use the last wiki that passed. The report says what failed.

Held-out cards (`spec/11-measurement.md`) are taken out of every place when they are held out.
The `place` a held-out card carries in a monthly form only says which place it measures.

## What never goes into the wiki

- Anything of the monthly check, as above.
- Personal stories: from a slip, only its words.
- A count, a share or a status written by hand.

## Why it works this way

- **Narrow places, broad pages.** A broad label ("agreement") hides what really goes wrong: inside
  one topic, one form can be right almost every time while its neighbour is mostly wrong. A place
  names that. Pages keep places that belong together in
  one view, and a hundred and sixty tiny pages turned out too fragmented.
- **The tutor's words, verbatim.** The wiki holds what was taught, not the agent's paraphrase of it.
- **The learner decides what the wiki says.** It is the teacher's memory: a wrong rule in it would
  be practised every day. Conclusions are the exception: in the author's build the agent's
  conclusions were accepted unchanged in 30 of the first 32 reviewed edits, so the agent writes
  them itself and the learner can still refuse any of them.

## Ready when

- After lessons 1 to 4 of `acceptance/`, every slip card is placed or listed without a place; the
  places `acceptance/` expects exist after the learner's yes; no card is in two places.
- A quote changed by one word, a section without Results, and a held-out sentence copied into a
  page each fail the check.
- An edit refused with a reason adds that reason to the list, and the same edit is not proposed
  again.
