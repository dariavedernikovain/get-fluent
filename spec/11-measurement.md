# 11. Measurement

Two questions: **does practice happen**, and **does it help**. A weekly report answers the first
and shows the trend of the second; a monthly check answers the second on sentences the learner
never practised.

Every answer is kept with its date and context, so anything not measured now can be measured
later from the record.

## Weekly report

Built by the daily run on a fixed day of the week (`spec/06-daily-run.md`), after it has brought
the answers home, so it covers every answer of the last seven days. Delivered like the daily report.
Plain facts: no streaks, no praise, no guilt. The figures of each week are kept in
`reports/weekly.jsonl`, one line a week, so the next report can compare.

| Figure | How it is counted |
|---|---|
| Sittings, X of the target | a sitting is a run of answers (tasks and words, every verdict but `skipped`; check answers excluded) with no gap over `SITTING_GAP` and at least `SITTING_MIN_ANSWERS` answers; the target is `TRAININGS_A_DAY` × 7 |
| Mistakes fixed on the first try, X of Y | over the learner's first answer of a day to each task (attempt 1): accepted and not aided; compared with last week |
| Fixed on the second try | when there were any |
| The hardest place | at least `HARDEST_MIN_ANSWERS` answers in the week, the lowest first-try share; on a tie, the one with more answers |
| The path | places that moved this week (into Learning, to Checking, to Known, back to Learning), and places waiting for room |
| New words | started this week, and how many of those were since recalled without the letter aid |
| The monthly check | the latest result, when one was taken this week |
| Lessons | held, recorded, not recorded (with dates), and new cards from them |
| Reports | tasks the learner reported: fixed, kept, waiting; any dispute waiting for the learner's call, whatever its date |
| A stale plan | a warning when the published plan is more than `STALE_PLAN_HOURS` old |

Answers to the monthly check never count here as practice.

## Monthly check

Optional, chosen at onboarding. It measures whether a place holds up on sentences the learner has
**never practised**: the learner's own slips held back from practice, and new sentences.

**Who makes it.** The daily run, on its first run of each month, when the learner chose the
check: it picks the places, holds out the slips, asks the model for the new sentences and the
judgments (`prompts/monthly-check.md`), and puts the form in the day plan.

**One form** (`contracts.md`, section 18) covers up to `CHECK_PLACES` of the learner's main places:
the ones with the most cards when the form is made. For each place:

- `CHECK_HELD_OUT` of the learner's own slips, **held out**: chosen, when the form is made, among
  the place's cards that never reached practice, and from then on kept out of every task, every
  round and every teacher phrase. Code enforces it.
- `CHECK_NEW` new sentences with that place's slip, written by the model and passed through the task checks
  (`spec/03-tasks-and-checks.md`), never repeating an earlier form or a practice phrase.
- `CHECK_JUDGMENTS` quick judgments: a sentence is shown, and the learner taps Correct or Wrong
  within `JUDGMENT_SECONDS`. Half are correct, half are not.

So a form has up to 16 fixes and 16 judgments, about ten minutes. A new form is due each month.

**On the page** (`spec/04-practice-page.md`): the check is offered before practice, with Start and
Later. Fixes show no verdict and have "I don't know". Judgments show a shrinking bar. At the end,
totals only: which ones were right stays hidden, so the next form is not practised by memory. A
form counts as taken once `CHECK_TAKEN` of it is answered; a half-done form comes back with the
rest.

**Results.** Only the first answer to each item counts. Almost counts as fixed. The report gives
the parts: own slips fixed, new sentences fixed, judgments right, judgments that timed out, and one
line per place. Check answers never touch practice progress.

**What to expect.** In the author's first form the fixes were at the ceiling, while the judgments
were not, and most of their misses were timeouts. Fixing with time to think comes first; judging
fast comes later. So the judgments and the timeouts are where progress shows.

## What is deliberately not measured

- **How long an answer takes.** After a miss the author writes examples of the rule on paper, so
  the time to an answer says nothing about recall. The only time limit is the judgments' format.
- **The share of deck words used in speech.** A word can be used only when the conversation calls
  for it; a percentage of the whole deck says nothing about how the learner speaks.
- **Days in a row.** A streak rewards the count, not the practice.

## Why it works this way

- **Transfer, not practice.** Getting a practised sentence right shows memory of that sentence.
  Held-out slips and new sentences show whether the rule transfers.
- **Judgments under time.** Fixing with time to think is a different skill from noticing a slip in
  speech. A timed judgment is the closest thing on a phone.
- **A trend, not proof.** All places start together, so the check shows a trend rather than what
  caused it (`docs/research.md`, "What we chose not to do").

## Ready when

- A held-out slip never appears in a task, a round or a teacher phrase, whatever the teacher asks.
- A form answered to `CHECK_TAKEN` counts as taken; its answers change no box and no path.
- The weekly report, run on a week of answers from `acceptance/answers.md`, gives the expected
  figures.
