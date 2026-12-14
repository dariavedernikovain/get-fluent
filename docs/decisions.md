# Decisions

The decisions that shaped Get Fluent, with their reasons. Dates are when the author decided, in her
own build. The spec files say how each one works; this list says why it is there.

| Date | Decision | Why |
|---|---|---|
| 2026-06 | Practice from the learner's own slips, not generated scenarios | Generated scenarios felt artificial; one's own phrasing is recognisable and sticks |
| 2026-09-08 | No paid model API: the model runs in the agent's own session | Weeks of a working API went by without practice; the bottleneck was practising, not the model |
| 2026-09-28 | The card carries the standard form, not always the tutor's | Tutors teach their own variety and sometimes a form the dictionaries do not back |
| 2026-10-24 | A card is a record; a task is written from it and checked | Half of the early "wrong" verdicts were for correct answers to cards used as exam items |
| 2026-10-26 | A blind reviewer sees each screen without the answer | Grader checks cannot see a missing piece of context; on its first run the reviewer found all seven known broken tasks |
| 2026-10-26 | No topic or rule label before the answer | A label named the fix and primed over-correction |
| 2026-10-26 | Word boxes: a miss stays in its box, a letter hint does not move up | One slip should not undo weeks; a hint does part of the recall |
| 2026-10-29 | A deterministic grader judges every answer; models stay out of the moment of judgment | Models grade short answers unreliably |
| 2026-10-29 | The learner may take a class of tasks out of practice (articles, for the author) | Tasks the learner finds unfair cost more than they teach |
| 2026-11-01 | After Not yet, a hint that names the rule and holds no word of the answer, then one more try | The earlier hint, built on the corrected sentence, gave the answer away in 80 of 84 tasks |
| 2026-11-02 | One surface: the phone page | Practice on two surfaces split it and repeated tasks |
| 2026-11-03 | Word swaps the tutor let pass are not practised | The sentence is grammatical, so there is nothing to look for |
| 2026-11-09 | No answer timing anywhere | After a miss the learner may write examples on paper; the time says nothing about recall |
| 2026-11-29 | A teacher model composes the rounds; a wiki of places is its memory | Rule boxes showed the learner neither meaning nor progress, and she wanted the model to decide |
| 2026-11-30 | Broad pages with narrow places inside | 160 tiny topic pages were too fragmented to use |
| 2026-12-06 | A place moves on after 5 of its last 6 first answers are right, then two checks on new phrases | The learner's own threshold; checks only on phrases never seen, so they measure the rule |
| 2026-12-06 | Task types `fix`, `gap`, `say`, each judged at once | No waiting for a model; a `say` answer nothing matches is judged later |
| 2026-12-07 | Only phrases the learner has not seen; two rounds a day plus two on request | A seen phrase is practised by memory of that phrase |
| 2026-12-14 | The agent writes conclusions in the wiki itself; other wiki changes wait for the learner | Its conclusions were accepted unchanged 30 times of the first 32 |
| 2026-12-14 | Publish a specification, not a plugin with code | The reader's own agent writes the code; there is no second copy of the code to keep in step |
| 2026-12-14 | v1 covers mistakes and words, with the teacher and the wiki; no rule boxes | That is the system in daily use; describing two selectors would describe one nobody uses |
| 2026-12-14 | Every word feature lives on the practice page | One surface, as decided on 2026-11-02 |
| 2026-12-14 | Drill tasks (`transform`) come into the teacher's rounds like `fix` tasks | They are the learner's own slips from the tutor's exercises |
| 2026-12-14 | A fresh slip without a place comes into the rounds too | A new learner has no places after the first lesson, and a slip should not wait for a place to be practised |
