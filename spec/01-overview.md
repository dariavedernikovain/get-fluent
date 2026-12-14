# 01. Overview

## The problem

A learner who takes lessons with a tutor usually knows the rules and still breaks them when
speaking. The tutor corrects a dozen slips a lesson; a week later the same slips come back,
because between lessons nothing made the learner produce the right form again. What closes that
gap is a large volume of producing the right form, and an hour with a tutor once or twice a week
cannot supply it (`docs/research.md`).

Get Fluent supplies it from the learner's own lessons.

## The path of a lesson

```
lesson transcript
  → cards: each correction, taught item and clear slip           (spec/02, model + code checks)
  → places: each slip sorted into a narrow place in the wiki     (spec/08, code + model)
  → tasks: each slip, and new phrases for each place             (spec/03, model)
  → checks: grader replay and a blind reviewer                   (spec/03, code + model)
  → the teacher's rounds for today (model proposes, code builds)  (spec/09)
    and reserve days (code alone)
  → the day plan inside the practice page                        (spec/06)
  → the learner answers; the grader judges at once               (spec/04, spec/05, code only)
  → answers come home; places move along their path              (spec/06, spec/09)
```

Words take a side road: a word the tutor taught becomes a word in the deck, practised by recall
and then in a sentence, on a schedule of boxes (`spec/07`).

## Who decides each step

| Step | Decided by | Why |
|---|---|---|
| What in a lesson is a correction | the model | it needs judgment over a messy transcript |
| Whether a quote is really in the transcript | code | it needs none |
| Which place a slip belongs to | code when the votes are clear, else the model; new places and disputed placements wait for the learner's yes | a wrong place is practised every day |
| What a task says | the model | writing needs language |
| Whether a task is fair | code (grader replay) and a blind model | each catches what the other cannot |
| Whether an answer is right | code | a model judges short answers unreliably |
| What to practise today | the model, within limits code enforces | the learner wanted the model to decide, and code keeps the ledger |
| Whether a place moves on | code, by fixed rules; the model may only make them stricter | the learner must be able to trust the path |
| What is unfair after all | the learner, by reporting a task | they just tried to answer it |

## One day

1. After lessons, at a fixed time, the daily run analyses new lessons, brings the learner's answers
   home, settles their reports, writes and checks tasks, lets the teacher compose rounds, and
   publishes the plan inside the page (`spec/06`).
2. The learner opens the page when they choose: two rounds a day, and more on request. Each answer
   gets its verdict at once.
3. The run's report tells the learner what happened and what waits for them.

Once a week a short report shows whether practice happened and how places move; once a month an
optional check measures transfer on sentences never practised (`spec/11`).

## Words this spec uses

| Word | Meaning |
|---|---|
| card | a record of one moment of a lesson: the learner's words, the correction, the rule |
| task | what the learner answers: `fix`, `transform`, `gap` or `say` |
| phrase | a card with every task built on it, or a sentence the model wrote for a place |
| place | one narrow decision that goes wrong for one reason |
| page (wiki) | a broad topic holding several places |
| path | a place's way through Learning, Checking and Known |
| round | one sitting: about 12 tasks and 12 words |
| day plan | today's rounds and a few reserve days, inside the practice page |
| profile | everything that depends on the language and the learner |
| the daily run | the agent's unattended run, once a day |
| the store | where the page saves answers, and the run reads them |
