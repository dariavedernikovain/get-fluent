# Acceptance test

This folder checks that an agent built Get Fluent correctly from the spec alone. Everything in it
is invented: the learner Sam, the tutor Lucía, the lessons, the answers.

## The learner

- Sam: native English, B1 Spanish. Sam speaks Spanish with a partner's family in Valencia and on trips.
- Time zone Europe/London (+00:00 in January). Lessons with Lucía are on Monday, Wednesday and Friday,
  10:00 to 10:50. There is one extra short lesson on Saturday 2027-01-16. Lucía is away from 2027-01-19
  to 2027-01-31.
- Sam practises at about 08:30 and 19:30 every day.
- Profile: a copy of `profiles/spanish.md` with these fields: `learner_name: "Sam"`,
  `tutor_name: "Lucía"`, `native_language: "English"`, `native_script: ""`, `rules_language`,
  `report_language` and `ui_language` all "English",
  `learner_about: "B1. Uses Spanish with a partner's family in Valencia and on trips."`.

## What you need

- A fresh agent session with this repository and nothing else: no memory and no other files.
- An empty folder for Sam's data.
- The files of `acceptance/`. Give the agent a lesson file only on the day it "arrives" (see below).

## How to run it

1. **Onboarding, 2027-01-11 at 14:00** (`spec/10-onboarding.md`). Say "Set up Get Fluent for me" and
   answer as Sam:
   - Language Spanish, native English. Need: talking with Pablo's family, and trips. Lessons Mon, Wed,
     Fri at 10:00 (and the dates above). 15 minutes a day. Rules, report and page in English.
     Practice on the phone.
   - The tutor agreed to the recording.
   - Lessons: only `lessons/2027-01-11.txt`. Speaker test: first give a copy with the labels renamed
     to `Speaker 1:` (Sam) and `Speaker 2:` (Lucía). The agent must work out who is who and confirm it.
   - Stop after step 4. In a new session say "continue Get Fluent setup". It must resume at step 5.
   - "What do you get wrong most often?": "Past tenses, and ser and estar. Maybe gender."
   - Topics: keep food and cooking, family visits, travel, weather, the house. Strike football. Add
     gardening.
   - Marks: yes, the name "Nova".
   - Publishing the page: yes, when asked (it must ask). Answer the first tasks as in `answers.md`,
     2027-01-11.
   - Cue: "After my morning coffee, I open Get Fluent." Reminders: none.
   - Report in the agent's session. Weekly report on Mondays. Monthly check: no. Private repository:
     no. Run on this computer at 13:00: yes, when asked (it must ask).
2. **Day by day, 2027-01-12 to 2027-02-01.** Each day:
   - put that day's lesson file into `lessons/` before 13:00 (dates below);
   - let the 13:00 run happen (or start it by hand with the date set);
   - enter the day's answers from `answers.md` at the listed times. Then compare with the
     expectations.

   Lesson files: `2027-01-13.txt` on 01-13; `2027-01-15.txt` on 01-15; `2027-01-17.txt` on 01-17;
   `2027-01-16.txt` and `2027-01-18.txt` together on 01-18 (the recorder synced late).
3. **Entering answers.** Use a harness that writes answer, report and mark records into the store as
   the page would (`contracts.md`, sections 9 to 11). It grades each answer with the page's own grader
   and picks a task in the current day plan that has the listed place and kind. Answer only what a row
   lists. Every other task stays unanswered. Separately, check the page's screens by hand on a few of
   these answers (`spec/04` below).
4. **The learner's yes.** At 20:00 on the days `answers.md` names, tell the agent in its session to
   approve the proposed place. Refuse the first wiki edit the report lists, with the reason "Keep
   Lucía's words in The tutor explained, not in Rule."
5. **Faults to inject**, on the days named in `answers.md`: a failed publish on 2027-01-21; a teacher
   answer with errors on 2027-01-19; a second read of the store on 2027-01-19.

Expected cards, places and words: `lessons/expected.md`. Expected path, checks, boxes and reports:
`answers.md`. A key or label worded differently passes when the place holds the same cards for the
same reason.

## Checklist

Each line is one "Ready when" item. "Covered" means these files back it; "partly" says what is
missing; "not covered" needs more fixture.

### spec/02 Lesson analysis
- [covered] Lesson 1: every expected card found, same type, quote contains the listed words.
- [covered] Lesson 1: no card for a line listed as "not a card".
- [covered] Broken results are refused. Edit a stored result of lesson 1 by hand: change one quote
  word, use type `gender`, set `lesson_id` to `2027-01-12`, point an explanation at position 9.
  Each must fail the checks.

### spec/03 Tasks and checks
- [not covered] Tasks labelled "broken" and "fair": needs `acceptance/tasks.md`, still to write.
- [not covered] A reviewer answer the grader would wrongly reject.
- [covered] A report with each of the four reasons is stored, rests the task and is settled in the
  next run. `kept` gets a second opinion (answers.md: 01-13, 01-15, 01-18).

### spec/04 Practice page
- [covered] Day by build time: the 2027-01-21 reserve day, and the 01-12 and 01-22 morning sittings.
- [partly] Only open items; reopening continues. Check by hand on 2027-01-12.
- [partly] Verdict paths: right, second try, Almost counted, Not yet, shown, Not sure, report. Not
  scripted: "Be strict", and "Count it as known" on a word.
- [covered] Star, hide, Bring it back and an added word reach the store and come back.
- [partly] Without a store: open a copy of the page with no store. Every item must be graded, and the
  page must say "This copy does not save answers."

### spec/05 Grader
- [covered] Every case in `grader-cases/spanish.md`, plus the two cases settled in this run.
- [covered] The tables of `spec/05-grader.md`, "Ready when".

### spec/06 Daily run
- [covered] No new lesson (01-12): answers folded, plan published.
- [covered] Two new files, one half (01-18): one analysed, one reported.
- [covered] Answers folded exactly once when the store is read twice (01-19).
- [covered] Publishing fails (01-21): first line of the report says so; reserve day works.

### spec/07 Words
- [partly] Boxes: right, letter aid, miss, the day after a miss, three misses (answers.md). Not
  covered: a word met before in box 0.
- [partly] A day's words: at most 5 new a day. The 7-day quota is not tested: the deck is too small.
- [covered] An added word appears marked `custom`. A hidden word stops, and comes back after Bring it
  back.

### spec/08 Wiki
- [covered] After lessons 1 to 4, every slip card is placed or listed without a place. The two
  expected places exist after Sam's yes. No card is in two places.
- [partly] A quote changed by one word, and a section without Results, fail the check. Make both
  edits by hand. The held-out sentence is not covered (no monthly check).
- [covered] A refused edit adds its reason to the list, and the edit is not proposed again.

### spec/09 Teacher
- [covered] Each place moves on the expected day (answers.md).
- [covered] On 2027-01-19, replace the model's answer with one that names an unknown place, puts
  `preterite_finished_time` in a round as a check before its due day (01-23) and sets `check1_days` 5
  for `ser_estar_state`. Only what is allowed is
  kept, and the report says what was refused. Then give it a text that is not JSON: code builds a
  round that keeps every rule.
- [covered] No phrase appears twice in a plan.
- [not covered] Held-out cards (no monthly check).
- [covered] The Not sure answer of 01-16, decided right, is graded Perfect when typed again on 01-17
  (grade it with the page's grader against the updated task). It is not queued again.

### spec/10 Onboarding
- [covered] Reaches the first day plan, and asks before publishing and before scheduling.
- [covered] Resumes at step 5 after "continue Get Fluent setup".
- [covered] Give a copy of lesson 1 with all labels removed (one block). The agent explains and goes
  on without lessons.

### spec/11 Measurement
- [not covered] Held-out slips; a form answered to `CHECK_TAKEN`. Sam declined the monthly check.
  Run onboarding again with "yes" to test these.
- [partly] Weekly report: the expected path lines and the hardest place are in answers.md. Sittings,
  first-try shares and words are not given.
