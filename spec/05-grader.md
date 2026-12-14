# 05. Grader

Plain code that turns an answer into a verdict, on the device, at once. No model is involved at
the moment of judgment: models grade short answers unreliably and over-correct (`docs/research.md`).

## One implementation

The same grader runs in three places: on the practice page, in grader replay when tasks are
checked (`spec/03-tasks-and-checks.md`), and on the grader cases. It must be **one piece of code**,
not three versions: write it once in the page's language (JavaScript in a web page) and have the
checks run that same code in a JavaScript runtime. In the author's build the checks cut the grader
out of the page by two marker comments and run it in Node. Two implementations drift apart, and
then the checks test something other than what the learner meets.

## Verdicts

| Verdict | On screen | Meaning |
|---|---|---|
| `perfect` | Right | the slip is fixed, and nothing else is off beyond a typo |
| `almost` | Almost | the slip is fixed, but something else differs; or, for `say`, the learner slipped on another place |
| `not_yet` | Not yet | the slip is not fixed, or the fix is wrong |
| `not_sure` | Not sure yet | `say` only: the answer matches neither a right way nor a known wrong way; the agent judges it later |

The grader is **strict about the words the fix changes and forgiving everywhere else**. A learner
may type the whole sentence or only the corrected part.

## 1. Normalisation

Both the answer and every expected answer go through the same steps before they are compared.

1. Unicode NFC (dictation may produce accents as combining marks). Straighten curly apostrophes
   and quotes. Lower case. Trim.
2. A hyphen between two letters becomes a space.
3. Remove every character that is not a letter, a digit, a space or an apostrophe. "Letter" means
   any Unicode letter, accented ones included, so "está" stays "está".
4. **Expansions from the profile** (`profiles/<language>.md`, "Grading"): contractions and other
   short forms written out, with and without the apostrophe, in a fixed order. English: "can't" →
   "can not", "I'm" → "i am", "'ve" → "have". Word boundaries are Unicode word boundaries.
5. **A second reading**, when the profile defines one: a short form that can mean two things is
   read both ways, and the answer gets the better verdict. English: "'s" as "is" or "has", "'d" as
   "would" or "had". Expected answers are always read the first way only, so a key with the second
   meaning is written out in full.
6. Collapse spaces.
7. Split into words. **Spelling variants** from the profile are mapped to one form, on both sides.
   English: British and American spellings ("travelled", "traveled").
8. **Accents.** By default they count: "esta" and "está" are different words. A profile may say
   they are folded (for a language where learners often type without them); then accents are
   removed here, on both sides.

**Words only** (section 6) also drop the profile's **leading words** from the start of the answer
and of the expected word (English: one leading "to", "a", "an" or "the"). Tasks never drop them:
there such a word may be the fix itself.

An answer that normalises to nothing is `not_yet`. An empty answer on the page is not graded at
all.

## 2. Building blocks

- **Word alignment.** Compute the longest common subsequence table L of two word lists a and b,
  where L[i][j] is the length for a[i…] and b[j…]. Walk from i = 0, j = 0: if a[i] equals b[j],
  emit `eq` and step both; else if L[i+1][j] ≥ L[i][j+1], emit `del` (a[i] only in a) and step i;
  else emit `ins` (b[j] only in b) and step j. When one list ends, emit the rest of a as `del`,
  then the rest of b as `ins`.
- **Word similarity.** For two words x and y: 2 × M / (length of x + length of y), where M counts
  matching characters by Ratcliff and Obershelp: find the longest common substring (on a tie, the
  one that starts earliest in x, then earliest in y), add its length, and repeat on the parts left
  of it and right of it. No "junk" heuristics. 1 means equal.
- **Anchor.** In an alignment of a with b, the anchor of a step is the position in b of the last
  `eq` before it, or −1 when there is none.
- **The fix.** Align the task's `said` (S) with an expected answer (E):
  - `added`: the set of words of E that the alignment inserts;
  - `removed`: the words of S that it deletes, each with its anchor (as "word@anchor");
  - a **region** is a run of steps that are not `eq`;
  - the **span**: over all regions, from the lowest to the highest position in E they touch. A
    region that inserts touches the positions of its inserted words. A region that only deletes
    touches both neighbours in E of the place where the words were: the positions anchor and
    anchor + 1 (clamped to E).
  - The **corrected part** is the stretch of E from the start of the span to its end.

## 3. `fix` and `transform`

For each expected answer in `accept`, and for each reading of the answer (section 1, step 5),
compute a verdict, and keep the best (`perfect` over `almost` over `not_yet`). For a `transform`,
S is the tutor's sentence and E the `accept` entry, the rest of the answer after the frame.

For one expected answer E, the answer A and the fix of S → E:

1. **The corrected part alone.** If A equals an unbroken stretch of E that covers the span, the
   verdict is `perfect`. So "fui", "fui al mercado" and the whole sentence all pass. Nothing is
   forgiven here: a partial answer must be exact.
2. **Words around the sentence.** Align A with E. Drop `del` steps at the very start (before the
   first step that is not `del`) and at the very end (after the last step that is not `del`),
   unless the word is one of the removed words (at any anchor). A learner may type "Sí," before the sentence, or the frame
   of a transform.
3. **Word order.** If any `ins` step inside the span inserts a word that A has elsewhere (as a
   `del` step anywhere, dropped ones included), the verdict is `not_yet`: the order was the slip.
4. **Each region of A against E.** Take its extra words (A's `del` steps) and its missing words
   (E's `ins` steps), each in order, and the region's anchor. Pair them by position:
   - **a pair:** if the missing word is in `added`, or "extra word@anchor" is in `removed`, the
     verdict is `not_yet`, at once. Otherwise, if their similarity is below `TYPO_SIMILARITY`, the
     verdict becomes `almost`; when the profile turns on `ending_rule_in_fix` and the two words
     differ by an ending (section 5, step 5), the verdict becomes `almost` too; otherwise the typo
     is forgiven.
   - **an unpaired missing word:** `not_yet` if it is in `added`, else `almost`.
   - **an unpaired extra word:** `not_yet` if "word@anchor" is in `removed`, else `almost`.
5. If nothing above lowered it, `perfect`.

What follows, and is intended:

- A word the fix adds must be typed exactly; a typo or a missing accent in it is `not_yet`.
- A word the fix removes is wrong only where it stood. Typed somewhere else, it is just an extra
  word: `almost`.
- A word outside the fix may carry a typo, or even another ending, and still be `perfect`, as long
  as it stays similar enough. For a language where endings carry agreement, the profile may turn
  on the **ending rule** of section 5 for `fix` too, so that a changed ending outside the fix is
  `almost`, not forgiven.
- A partial answer with a typo is `almost`: step 1 needs an exact match, and in step 4 the rest of
  E counts as missing.
- A correct reordering of the whole sentence is `almost`. The learner can count it.

A `transform` is graded the same way. The frame typed in front of the answer is dropped by step 2,
so "where the station is" and "Could you tell me where the station is" both pass, while "where
is the station" fails on word order (step 3).

## 4. `gap`

1. Remove the brackets in `said` and the word in them. Fill the blank with the expected answer,
   word for word, and only then normalise the filled sentence. Note where the blank starts and
   ends, in words.
2. For each expected answer and each reading, the answer is `perfect` if it equals the expected
   answer, or if it is an unbroken stretch of the filled sentence that covers the whole blank.
3. Otherwise `not_yet`. A gap has no Almost and forgives no typo: the blank is the fix.

## 5. `say`

The learner says a whole sentence. Before comparing, the profile may drop words that vary freely
in this task type (English: articles). For the cost of an answer against a right way, align them
and count extra words plus missing words, across the whole sentence.

1. Compare the answer with every right way in `accept`, in every reading. A cost of 0 is
   `perfect`.
2. Keep the right ways with the lowest cost: the nearest.
3. **The patterns of the wrong ways.** For each entry in `wrong`, find its own nearest right way,
   and record what it changes there: its extra words, each with a **run** (the word and up to two
   words before it in the wrong way), and its missing words.
4. **Own mistake.** For each nearest right way of the answer and each pattern of this task's own
   place: the pattern's extra and missing words must all be among the answer's extra and missing
   words (counted as multisets). If so, it is a hit when either nothing is left after taking them
   out, or the pattern has extra words and every one of its runs appears in the answer as
   consecutive words. Among hits, prefer the one that leaves the fewest words. A hit gives
   `not_yet` with that wrong way's `why`.
5. **Typo.** If, against any right way, the answer has as many extra as missing words, and every
   extra word is a typo of the missing word in the same position, the verdict is `perfect`. A typo
   means a similarity of at least `TYPO_SIMILARITY` and not an **ending change**: strip one ending
   of the profile's list from either word; if what is left is the start of the other word, the two
   differ by an ending, and that is a slip, not a typo (English endings: -s, -es, -ed, -d, -ing).
6. **Another place's mistake.** For each nearest right way, take out the patterns of other places
   one by one, the same way as in step 4. If at least one came out and nothing is left, the verdict
   is `almost`, with their `why` lines.
7. Otherwise `not_sure`, with the first nearest right way shown as "A right way".

A `say` task gets no second try. Its Almost and Not sure are saved at once, as not accepted.

## 6. Words

A word answer is compared with each accepted form of the word as whole strings, after steps 1 to
6 and 8 of normalisation and the leading words:

- if the answer contains the form as whole words, the score is 1 (so "un puesto" passes for
  "puesto"; so does a longer answer that contains it);
- otherwise the score is the similarity of the two strings (section 2, spaces counted as
  characters).

The best score decides: at least `WORD_RIGHT` is `perfect`, at least `WORD_CLOSE` is `almost`,
below is `not_yet`.

## 7. What the answer screen shows

The grader also returns what the screen needs to show what differs:

- **"You typed"**: the answer with its differences from the nearest expected answer marked: extra
  words struck through, missing words underlined. Shown only when the verdict is not `perfect`,
  and unmarked when the answer has fewer than half the words of the expected one.
- **"The fix"**: the task's sentence with the words the fix adds highlighted and the words it
  removes struck through. For `gap`, the sentence with the answer in the blank. For `say`, the
  nearest right way.
- **"Still off"**, for an Almost: each remaining difference of the answer as "x → y", "x: remove"
  or "add y", taken from the alignment of the whole answer with the nearest expected answer.

## Where the profile comes in

| Hook | English, in the author's build | What another language needs |
|---|---|---|
| expansions | contractions with and without the apostrophe | its own short forms, or none |
| second reading | 's as is or has, 'd as would or had | its own ambiguous short forms, or none |
| spelling variants | British and American | regional spellings, or none |
| accents | not applicable | count (the default) or folded |
| leading words, for words only | to, a, an, the | articles or particles, or none |
| words dropped in `say` | articles | words that vary freely there, or none |
| ending list | s, es, ed, d, ing | its own inflection endings |
| ending rule in `fix` | off | on where endings carry agreement |

The thresholds (`TYPO_SIMILARITY`, `WORD_RIGHT`, `WORD_CLOSE`) were tuned on English. Check them
on the grader cases of a new language before you trust them.

## Grader cases

`grader-cases/<language>.md` holds a table of cases: a task (type, `said`, `accept`, `frame` for
`transform`, `wrong` for `say`), an answer, and the verdicts it may get. Every case must keep its
verdict whenever the grader changes. Cases come from three places: the examples in this file,
disputes the learner reported and the daily run settled (`spec/03-tasks-and-checks.md`), and
answers the blind reviewer gave that the grader wrongly rejected.

## Why it works this way

- **Strict on the fix, forgiving elsewhere.** The point of a task is one slip. An answer that fixes
  it but drops a comma or misspells an unrelated word is right; an answer that misspells the very
  word the fix adds is not.
- **The corrected part alone is enough.** Typing a whole sentence on a phone is slow; the learner
  often types only the fix.
- **Two readings of a short form.** "It's been" and "I'd seen" are right answers; reading the
  short form only one way graded them wrong.
- **Word order is a slip.** A sentence with all the right words in the wrong place has not fixed a
  word-order slip.
- **No model at the moment of judgment.** A deterministic grader gives the same verdict to the same
  answer every time, and every unfair verdict can become a test.

## Ready when

- Every case in `grader-cases/` gets one of its expected verdicts.
- With a Spanish profile with no expansions, accents counted, `said` "Ayer voy al mercado con mi
  hermana." and `accept` ["Ayer fui al mercado con mi hermana."]:

| Answer | Verdict | Why |
|---|---|---|
| Ayer fui al mercado con mi hermana. | perfect | the whole sentence |
| fui | perfect | the corrected part alone |
| ayer fui al mercado | perfect | a stretch that covers the fix |
| Ayer fui al mercado con mi madre. | almost | a word outside the fix differs beyond a typo |
| Ayer fui al mercado con mi hremana. | perfect | a typo outside the fix |
| ayer fui al mercdo | almost | a partial answer must be exact |
| Ayer fue al mercado con mi hermana. | not_yet | the word the fix adds is wrong |
| Ayer voy al mercado con mi hermana. | not_yet | the slip is still there |
| Sí, ayer fui al mercado con mi hermana. | perfect | a word before the sentence is dropped |

- With `said` "Mi hermana es cansada hoy." and `accept` ["Mi hermana está cansada hoy."]: "esta"
  without the accent is `not_yet`; "Hoy mi hermana está cansada" is `almost`.
- With the `say` task "Yesterday I was at home.", `accept` ["Ayer estuve en casa."], and `wrong`
  "Ayer estaba en casa." (own place) and "Ayer estuve en la casa." (another place): "Ayer estaba
  en casa" is `not_yet` with its why; "Ayer estuve en la casa" is `almost`; "Ayer yo estuve en
  casa" is `not_sure`.
