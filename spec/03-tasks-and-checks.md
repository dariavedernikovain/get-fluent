# 03. Tasks and checks

A card records what happened in a lesson. A task is what the learner answers, and it has to be
fair: answerable from the screen alone, with one slip, graded right when the answer is right.
This stage writes tasks and keeps unfair ones away from the learner.

Three checks stand between a written task and the learner, and a fourth comes after:

1. **Grader replay** (code). The page's own grader plays the task with its expected answers.
2. **Blind review** (model). A second model sees only the screen, answers it as a learner would,
   and says whether the task is fair. Its answers then go through the grader too.
3. **Grader cases** (code). Every past dispute that was settled stays a test, so the same unfair
   verdict cannot come back.
4. **The learner's report**, from the answer screen, when a task still turns out unfair.

## Task types

| Type | The screen shows | The learner gives | Written from |
|---|---|---|---|
| `fix` | a sentence with exactly one slip | the corrected sentence, or only the corrected part | a card with a learner quote, or a model phrase for a place |
| `transform` | the tutor's drill sentence and the start of the answer (`frame`) | the rest of the answer | a card from a drill (the tutor gave a sentence to change) |
| `gap` | a sentence with one blank, and the base form of the hidden word in brackets when needed | the word or words for the blank | a model phrase for a place |
| `say` | a thought in the learner's native language | the whole sentence in the language learned | a model phrase for a place |

A task built from the learner's own card is `by: "learner"`. A phrase the model writes for a
place is `by: "model"`; the teacher asks for those (`spec/09-teacher.md`). Both pass the same
checks. Field by field, a task is in `contracts.md`, section 7.

`gap` tasks are only for places where the slip is the form of a word (a tense form, an agreement
ending). Where the slip is a missing word or a word that does not change, the blank and the word
in brackets would give the answer away; such places get `fix` and `say` tasks only. The wiki marks
those places (`no_gap` in `spec/08-wiki.md`).

## Steps

| Step | Who | What |
|---|---|---|
| 1. Find what needs a task | code | new slip and item cards with a learner quote and no task yet (`spec/02-lesson-analysis.md`, routing); places that need model phrases (`spec/09-teacher.md`) |
| 2. Write | model | `prompts/task-writing.md`: one task per card, or `skip` with a reason when no fair task exists |
| 3. Grader replay | code | the checks below; a failing task goes back to the model with the reasons, once; then it is dropped and named in the daily report |
| 4. Blind review | model, then code | `prompts/blind-reviewer.md` on the screens of new and changed tasks; then the grader grades the reviewer's answers |
| 5. Act on the review | model | rewrite or skip every task the review flagged; a rewritten task goes through steps 3 and 4 again. A model phrase the review flagged is dropped, not rewritten |
| 6. Release | code | a task may enter a day plan only when it passes step 3 and its current screen was reviewed `clear` (new: in the author's build the review is a step of the daily run, and the build does not check it). Exception: model phrases outside the review's sample (`spec/09-teacher.md`) are released after the other checks |

## Grader replay: the checks

Every task:

- Every field the contract requires for its type is there (`contracts.md`, section 7).
- `accept` is not empty, and every answer in it is graded Perfect.
- Every answer in `pass` is graded Perfect. Every answer in `fail` is graded Not yet.
- `hint` exists and gives no answer away. Normalise the hint like an answer; then no word that the
  fix adds may stand in it, nor the same word with an ending from the profile's ending list taken
  off either side. (An irregular form, such as "fue" for "fui", slips through this check: the
  blind review and the author must catch it.)
- A task whose fix only adds, removes or swaps words the profile lists in `excluded_fix_words`
  never reaches practice (for a learner who took a whole class of words out of practice).

`fix`:

- `said` is not one of the `accept` answers.
- `said` typed back unchanged is graded Not yet.
- The fix is small: comparing `said` with each answer, at most `FIX_MAX_REGIONS` separate places
  change, and the stretch from the first change to the last is at most `FIX_MAX_SPAN` words
  (`parameters.md`). A sentence that needs two separate fixes is two tasks, or none.
- The corrected part alone (`spec/05-grader.md`, section 2) is graded Perfect, because the learner
  may type only that.
- An answer keeps the learner's fillers: a filler word from the profile's list that stands in
  `said` stays in every answer, unless dropping it is the fix itself. Otherwise a learner who
  keeps it would be told Not yet.

`transform`:

- `frame` exists, and `frame` followed by each answer is graded Perfect.
- `said` typed back unchanged is graded Not yet.

`gap`:

- `said` holds exactly one blank `_____`.
- The word in brackets is not itself an answer.
- Each answer is graded Perfect both alone and written into the whole sentence.
- The sentence with the blank left empty is graded Not yet.
- The place is not marked `no_gap`.

`say`:

- `native` exists.
- Each answer in `accept` is graded Perfect.
- Each known wrong answer in `wrong` has a `why` and a `place` that exists in the wiki, and is not
  graded as one of the right answers.
- A wrong answer of the task's own place is graded Not yet and shows its own `why`. A wrong answer
  that belongs to another place is graded Almost: the learner got this task's point and slipped
  elsewhere.
- At least one wrong answer belongs to the task's own place.

Grader cases: each case in `grader-cases/` for this task keeps its expected verdict.

## Extra checks for model phrases

A phrase the model writes for a place (part B of `prompts/task-writing.md`) also passes, by code:

- **A personal scan.** No names, numbers, dates or words from the learner's life. A phrase that
  fails is dropped, not repaired: no one reads it by hand in an unattended run.
- **The monthly check stays unseen.** No phrase may repeat or paraphrase a sentence of the monthly
  transfer check (`spec/11-measurement.md`), or the check would measure practice instead of
  transfer. A flagged phrase is dropped.

A phrase that fails grader replay gets one repair, then it is dropped. When the daily run writes
many phrases at once, the review may take a sample (`spec/09-teacher.md` says which).

## Blind review

The reviewer gets each screen exactly as the learner will see it, without `accept`, `pass`,
`fail`, `hint` or `point`, and has no tools: it cannot look the answer up. It answers like a
careful learner (`answer`, the whole sentence; `short`, the shortest part a learner might type;
`also`, up to four other answers a fluent speaker would accept) and gives a verdict:

| Verdict | Meaning | What happens |
|---|---|---|
| `clear` | one thing is wrong, and the screen says enough to fix it | the task may be released |
| `unclear` | it could be asking for different things | rewritten or skipped |
| `unsolvable` | the answer depends on something the screen does not show | rewritten or skipped |
| `no_error` | the sentence on the screen is already correct | skipped |

Then code grades the reviewer's `answer`, `short` and `also` with the page's grader:

- An answer graded Not yet is a rejection. The task's author (the model that writes tasks) looks
  at it: if the answer is right, it goes into `accept` (a whole answer) or `pass` (a part), and the
  task is checked again; if it is wrong, the author notes why, and the task stays.
- An answer graded Almost or Not sure is listed for the author, who adds it to `accept` when it is
  a natural right answer.

The verdict is stored with a fingerprint of what the screen shows and accepts: a hash of `type`,
`said`, `frame`, `native`, `context` and `accept`. A task whose fingerprint changes is reviewed
again by itself.

The reviewer must not be the model session that wrote the tasks with the answers in view. In the
author's build it is a separate agent with no tools and no access to files.

## The learner's report

On the answer screen the learner can report a task (`contracts.md`, section 10) with one of four
reasons: `also_right` (my answer is right too), `unclear` (it is unclear what to fix), `no_error`
(there is no mistake), `other` (with a note).

- The answer on that screen does not count.
- The task rests at least `REST_AFTER_REPORT` days and stays out of practice until the report is
  settled.

The next daily run settles every open report, with `prompts/report-settlement.md`:

| Decision | When | Then |
|---|---|---|
| `fixed` | the task was unfair | rewrite it, run the checks and the review again |
| `skipped` | no fair task exists for this card | the card stays as teaching |
| `kept` | the task is fair and the answer was wrong | a second opinion: the blind reviewer sees the screen, the learner's answer and the accepted answers, and says whether the answer fixes the slip |

- When the second opinion disagrees with `kept`, the case waits for the learner's own call, which
  the daily report asks for.
- Every settled case where the learner's answer was judged right or wrong becomes a grader case
  with its expected verdict.
- The daily report says, for each report, what was decided and why, in plain words.

## Why it works this way

- **Half of the early "wrong" verdicts were for correct answers.** Cards used as exam items were
  unanswerable or graded the tutor's whole rephrasing. Tasks became a separate thing with their own
  checks.
- **Code cannot see a missing piece of context.** "He asked... What was" with "the time" nowhere on
  the screen passes every grader check. Only a reader who does not know the answer notices. On its
  first run in the author's build the reviewer found all seven known broken tasks hidden among 32.
- **The hint names the rule, never the answer.** When the second try showed a line built on the
  corrected sentence, it gave the answer away in 80 of 84 tasks, and the learner copied it.
- **Whoever wrote a task should not be the only judge of a complaint about it.** Hence the second
  opinion, and the learner's own call when the two disagree.
- **A settled dispute becomes a test.** Graders change; a test keeps an old unfairness from coming
  back.

## Ready when

- Every task in `acceptance/` labelled "broken" is stopped by grader replay or by the review, and
  every task labelled "fair" is released.
- A reviewer answer that the grader would wrongly reject is reported for that task.
- A report with each of the four reasons is stored, rests the task, and is settled in the next run
  with one of the three decisions; a `kept` decision gets a second opinion.
