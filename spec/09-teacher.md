# 09. Teacher

_As of 2026-12-14. The teacher is the youngest part of the author's build: it composes the daily
rounds since 8 December 2026, and its rules may still change. Parameters are in `parameters.md`,
section "Teacher"._

The teacher decides what the learner practises today, by place (`spec/08-wiki.md`). A model
proposes; code checks the proposal, builds the rounds, and builds them alone when the proposal is
unusable. Every place moves along a path the learner can see.

## The path of a place

| State | Meaning |
|---|---|
| not started | the place exists, nothing is practised yet |
| Learning | practised in the rounds; at most `LEARNING_CAP` places at once |
| Checking | waiting for two checks on new sentences |
| Known | both checks passed |

**What counts.** Only answers to tasks count, and only the learner's first answer to a **phrase**
on a day. A phrase is a card with every task built on it (the learner's own task and any model task
made from the same card), or a model phrase. Right means accepted with no hint: an Almost the
learner counted is right; a second try is always aided, so it is never right; `shown` is not right. Left
out: monthly check answers and held-out cards, skipped answers, answers on a reported screen, and
cards of places that are not trainable, and cards still waiting for the learner's yes on their
place. An answer to a card without a place counts for no place; when the card later gets a place,
the replay counts the answer there. A phrase is **new** to the learner when it was never shown to them before; the learner's own
lesson phrase is new the first time it comes as a task. A `say` answer that waits in the "Not sure yet" queue counts once it is decided,
on the day it was given.

**Moves:**

- **Not started → Learning:** on the place's first counted answer, while Learning has room. When
  it is full, the answer still counts and the place waits; it enters on its next answer after room
  opens.
- **Learning → Checking:** the place has at least `PATH_WINDOW` counted answers, and of the last
  `PATH_WINDOW` of them at least `PATH_RIGHT` are right, they fall on at least `PATH_MIN_DAYS`
  days, the last `PATH_LAST_RIGHT` are right, and at least `PATH_NEW_SHARE` were on new phrases.
  The window is the place's whole history of counted answers, check answers included, and it never
  resets. While the model holds the place (`hold`), it stays in Learning; the hold lasts until the
  model lifts it.
- **Check answers.** In Checking, an answer counts for the check only when it is on a phrase new to
  the learner, written by the model, and given on or after the due day. Any other answer is stored
  and moves nothing; a wrong one is not a miss.
- **First check:** due `CHECK_1_DAYS` (default 7) days after the day the place entered Checking.
  It passes when `CHECK_PHRASES` check answers are right, with no check answer wrong; they may
  come over several rounds and days.
- **Second check:** due `CHECK_2_DAYS` (default 30) days after the first passed. Passing it makes
  the place Known.
- **A wrong check answer:** back to Learning at once, even when Learning is full. Both checks start
  again later.
- **Known → Learning:** only when the model asks for it and there is evidence: the tutor corrected
  the slip again in a later lesson, or the learner missed it since.

A check that is never answered does not expire; the report marks it overdue.

**The start.** Before the start, answers are counted but no place enters Learning. On the first
day the model sees the places the learner already answered, with their last answers, and picks up
to `LEARNING_CAP` to start with; code fills any free slot (places with fresh slips first, then
misses, then the most answered). The chosen places are in Learning from then on, with their whole
history; other places enter on their next answer as room opens.

The path is replayed from all recorded answers, in the order they were given, at every daily run,
with the model's decisions applied from the day they were made. A card's answers belong to the
place the card is in now, so history follows a card when places are merged or split. An answer
decided later ("Not sure yet") takes its place in the replay on the day it was given.

The page keeps its own copy and moves it after each answer by the same rules, with the decisions
it got in the plan, so the learner sees a move at once (`spec/04-practice-page.md`, My path). The
next daily run's replay is the truth. The copy in the plan holds, per place: key, label, state,
since, its last counted answers (day, right, new, own), and for Checking the check number, due day
and the check answers passed; plus the cap and the number of places waiting.

## The rounds of a day

A day has `ROUNDS_A_DAY` regular rounds and `SPARE_ROUNDS` spare ones, each of `ROUND_TASKS`
tasks. Words are added to each round by `spec/07-words.md`.

### What the model gets

`prompts/teacher-round.md` followed by the day's view, as JSON:

- `day`, and `rules`: the round's numbers (`tasks`, `per_place`, `min_places`, `min_fresh`,
  `max_checks`, `check_phrases`, the task types, `say_cap`, `say_trusted`), the limits of path decisions
  (`learning_cap`, `check1_days`, `check2_days`) and `rounds`, how many rounds to compose;
- `start_needed`, and before the start `history`: the answered places with their last answers;
- `places`: places with tasks the learner can still be shown, each with its key, its one-line
  rule (the place's `label`), its state, the stock of tasks by type (the learner's phrases and the model's), how many of
  the model's phrases the learner has not seen, its fresh slips, and for Checking the check number
  and its due day;
- `learning`: each place in Learning with its last counted answers (day, right or not);
- `fresh_errors`: slips from lessons of the last `FRESH_DAYS` days that were not practised yet;
- `recent`: by day, the place, type and result of each task answered in the last week;
- `say_checked`: how many `say` answers have been judged so far.

No task keys: the model chooses places, numbers and types; code chooses the tasks.

### What the model answers

```json
{ "rounds": [ { "places": [ { "place": "preterite_finished_time", "tasks": 3, "types": ["fix", "gap", "say"], "why": "two fresh slips this week" } ] } ],
  "path": [ { "place": "ser_estar_state", "do": "hold", "value": true, "why": "the right answers were all on the learner's own phrases" } ] }
```

`do` is one of `start`, `hold` (`value` true or false), `check1_days`, `check2_days`,
`check_phrases`, `relapse`. `types` lists the types the model prefers for the place, not one per
task. The learner's own phrases come in through their checked task, `fix` or `transform` (a drill);
a `transform` counts as a `fix` among the round's types (decision of 2026-12-14). `rules.rounds` counts the regular
and spare rounds still to compose.

### How code vets it

- **Rounds:** unknown places, places repeated in a round, places with no task the learner can be
  shown, and Checking places whose check is not due are dropped. The number of tasks is clamped to
  `TASKS_PER_PLACE` (and raised to the check's minimum on a check). Unknown types are dropped and
  code chooses its own.
- **Path:** code accepts only decisions **stricter than its own minimum**: `start` only before the
  start and at most `LEARNING_CAP` places; `check1_days` within 7 to 21, `check2_days` within 30
  to 60, `check_phrases` at least `CHECK_PHRASES`; `relapse` only from Known and only with
  evidence. Every refusal goes into the report, with its reason.
- `hold` is accepted for a place in Learning; a decision for a place in another state is refused.
  `check1_days` and `check2_days` apply to the next check the place enters. Decisions stay until
  the model changes them.
- What survives vetting is **topped up** by the composing rules below. When the answer is not JSON,
  or nothing usable is left, or the composed round still breaks a rule, **code builds the round
  itself**, by the same rules. That is not a failure, only a line in the report, which names each
  round's source: the model (with code's additions) or code.

### How a round is composed

The same for the model's proposal and for code's own round:

1. **Due checks** come in first, at most `MAX_CHECKS` a round, each only with enough model phrases
   the learner has not seen; otherwise the check waits.
2. **Fresh slips:** at least `MIN_FRESH` from the last `FRESH_DAYS` days of lessons, when there are
   that many. A fresh slip whose card has **no place yet** comes in too, with its checked `fix` or
   `transform` task: it fills a round like a place of its own with one task. So practice starts with the first
   lesson, before any place exists, and no slip waits for a place to be practised (decision of
   2026-12-14).
3. **Lesson marks** (below) lead the day's first round.
4. **Too many tasks:** cut from the end, never a check, a mark or a fresh slip still needed.
   **Too few:** add new places (with fresh slips first, then Learning, then places the learner
   answered, then the rest; never Checking or Known), then grow places up to 3 tasks. Fewer than
   `MIN_PLACES` places: a place with more than one task gives one to a new place.
5. **`say` cap:** at most `SAY_CAP` `say` tasks a round until `SAY_TRUSTED` `say` answers have been
   judged (on the page or by the agent).
6. **Within a place:** marked tasks first, then fresh slips, then the learner's phrases and the
   model's taken in turn, about half and half. A check takes only model phrases the learner has not
   seen.
7. **Only phrases the learner has not seen.** A phrase is a card with every task built on it, or a
   model phrase. The learner's own slip comes back while their last counted answer to it is wrong.
   No phrase appears twice in the whole plan, reserve days included.
8. **Short rounds.** With fewer places, fresh slips and phrases than the rules need, the round is
   shorter. It never repeats a phrase to fill up, and the report says why it is short.
9. **Order:** never three tasks of one place in a row, avoid the same place twice in a row, the
   place with the most tasks left first, and change the type where possible.

**Excluded** from every round: types and words the profile keeps out of practice, slips the agent
noticed of types marked `agent_noticed: library`, anything of the monthly check (held-out cards,
and phrases close to its sentences), hidden and reported tasks, tasks resting after a report, a
learner's phrase without a checked `fix` or `transform` task, and any task that fails grader replay.

**Spare rounds** are marked `spare` and shown only after "One more round". Spare rounds the learner
never opened (no phrase shown) come first the next day, with their open tasks.

**Reserve days** are built by code alone, by the same rules. A round short of new phrases there is
filled with phrases the learner has seen: first the ones whose last answer was wrong, then shown
but unanswered, then right ones, the oldest first; at most 3 a place, never a Checking or Known
place. Such a phrase does not count as new on the path. On a day with a daily run, a short round
stays short; the shortage becomes a request for model phrases.

## Model phrases for places

The rounds need phrases the learner has not seen. Before the final rounds, code composes them once
as a trial and lists what is short (`needs`), each as a place, a number and a reason, in this order: places with an open lesson mark,
Checking places short of phrases for their check, Learning places with fewer than 2 open tasks,
then what today's rounds lacked, spread over Learning places with the fewest unseen phrases.

The agent writes exactly what is listed, with part B of `prompts/task-writing.md`, using the
place's rule and its wiki section, a different approved topic for each phrase, and the types the
place lacks. Then the rounds are composed again, with the new phrases. Every phrase passes the
checks of `spec/03-tasks-and-checks.md`, the extra checks for
model phrases included. When there are more than 12 new phrases, the blind review takes a sample:
every `say` task, every phrase for a check, then one phrase of each other place, up to 12. A
flagged phrase is dropped.

## The "Not sure yet" queue

A `say` answer that matches neither a right way nor a known wrong way (`not_sure`) waits for the
next daily run:

1. **Collect** each such answer once, keyed by the task and the normalised answer. Skip an answer
   that is already decided, or that a later change to the task already covers.
2. **Decide**, by the language only, with `prompts/not-sure.md`:
   - `right`: it says the thought naturally, and the place's form is right. It is added to the
     task's `accept`.
   - `wrong`: it has the place's own mistake (with or without others). It is added to `wrong`, with
     the task's place.
   - `close`: the place's form is right but there is one mistake of another place. It is added to
     `wrong`, with that other place.
   - Unsure: leave it in the queue.
3. Every change to a task passes grader replay, or is rolled back and reported.
4. The decision is stored with the answer's task and time. On the path, `right` counts as right,
   `wrong` and `close` as not right, on the day the answer was given. Next time the same answer is
   graded on the spot.

## Lesson marks (optional)

During a lesson the learner or the tutor can mark something to practise by addressing an assistant
by name ("Nova, let's practise this"), chosen at onboarding.

- **Find:** code lists turns that start with the name or a close transcription of it (up to two
  filler words before it), in lessons not yet scanned, each with the four turns before it and the
  lesson's cards with their places.
- **Decide** (`prompts/lesson-marks.md`): the model says whether it really was an address to the assistant, and if so, which
  place and which card it is about (or no card). Unsure means no.
- **Effect:** an open mark puts its place in the day's first round with 2 to 3 tasks, its tasks
  first and protected from cuts, and its place first in `needs`. A mark closes after one answered
  task of its card (two of its place when it has no card), or after 14 days.

## State between runs

The teacher keeps: the start and its day, the model's path decisions and relapses, the decisions
of the "Not sure yet" queue, lesson marks and the lessons already scanned for them, unopened spare
rounds, and the answers already counted, for the report. The model's phrases are stored like any
task (`contracts.md`, section 7).

## The report

One block in the daily report: how many answers the path took since the last run, what moved
(place, from, to), the "Not sure yet" answers decided and waiting, lesson marks found and kept, the
model phrases written and dropped (by which check), the rounds of today (how many, which came from
the model and which from code, and the model's reasons, path decisions included), and anything that
failed.

## Why it works this way

- **The learner wanted the model, not themselves, to decide what to practise,** and to see
  progress. Boxes of rules had shown neither.
- **Fresh phrases.** A phrase seen before is practised by memory of that phrase; a new one tests the
  rule.
- **Checks on the model's phrases only.** The learner's own slip is easy to remember from the moment
  the tutor corrected it; a check should measure the rule.
- **The model proposes, code disposes.** Code holds the ledger and a minimum the model can only
  make stricter, so a bad answer from the model costs at most a round built by code.
- **5 of 6 over 2 days, then two checks weeks apart.** Short gaps for an early skill, long gaps for
  retention (`docs/research.md`); the numbers are the learner's own choice.

## Ready when

- Given the answers of `acceptance/answers.md` day by day, each place moves on the path on the day
  the acceptance file expects.
- A model answer with an unknown place, a check before its due day and a `check1_days` of 5 keeps
  only what is allowed and says what was refused; a model answer that is not JSON gives a round
  built by code that keeps every rule.
- No phrase appears twice in a plan; no held-out card ever appears.
- A `not_sure` answer, decided `right`, is graded Perfect on the page the next day, and is not
  queued again.
