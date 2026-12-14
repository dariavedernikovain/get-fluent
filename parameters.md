# Parameters

Every number and list that tunes Get Fluent, in one place. The behaviour that uses each one is
described in the file named in its row. Change a value here, not in the text of the spec.

The values are the ones in daily use by the author's own Get Fluent. Where a value came from a
study rather than from use, `docs/research.md` says so.

## Practice day

| Name | Value | Meaning | Used in |
|---|---|---|---|
| `ROUND_TASKS` | 12 | tasks in one round | `spec/09-teacher.md` |
| `ROUND_WORDS` | 12 | words in one round | `spec/07-words.md` |
| `ROUNDS_A_DAY` | 2 | rounds offered each day | `spec/04-practice-page.md` |
| `SPARE_ROUNDS` | 2 | extra rounds after "One more round"; unopened ones come first the next day | `spec/04-practice-page.md` |
| `RESERVE_DAYS` | 3 | days built ahead for days without a daily run | `spec/06-daily-run.md` |
| `FRESH_DAYS` | 7 | a lesson slip this recent and not yet practised counts as fresh | `spec/09-teacher.md` |
| `REST_AFTER_REPORT` | 2 days | a reported task rests this long at least | `spec/03-tasks-and-checks.md` |
| `DONE_WINDOW` | 20 hours | an answer this recent marks an item done for the day, if it came after the day began | `spec/04-practice-page.md` |

## Tasks and checks

| Name | Value | Meaning | Used in |
|---|---|---|---|
| `FIX_MAX_REGIONS` | 2 | places in a sentence that one fix may change | `spec/03-tasks-and-checks.md` |
| `FIX_MAX_SPAN` | 6 words | the longest stretch one fix may change | `spec/03-tasks-and-checks.md` |
| `HINT_WORDS` | 3 to 14 | length of a hint | `prompts/task-writing.md` |
| `POINT_WORDS` | 3 to 12 | length of the one-line rule after the answer | `prompts/task-writing.md` |
| `PASS_ANSWERS` | 2 to 3 | right answers listed in `pass` for a `fix` task | `prompts/task-writing.md` |
| `REVIEW_VERDICTS` | clear, unclear, unsolvable, no_error | what the blind reviewer may say | `spec/03-tasks-and-checks.md` |

## Grader

| Name | Value | Meaning | Used in |
|---|---|---|---|
| `TYPO_SIMILARITY` | 0.8 | outside the words the fix changes, a word at least this similar to the expected one is a typo and forgiven; a less similar word makes the answer Almost | `spec/05-grader.md` |
| `RETRIES` | 1 | second tries after Not yet, for tasks with a hint, not `say` | `spec/04-practice-page.md` |
| `WORD_RIGHT` | 0.95 | similarity at which a word answer is right | `spec/05-grader.md` |
| `WORD_CLOSE` | 0.80 | similarity at which a word answer is close | `spec/05-grader.md` |

## Lesson analysis

| Name | Value | Meaning | Used in |
|---|---|---|---|
| `QUOTE_MAX_WORDS` | about 12 | longest learner quote on a card | `spec/02-lesson-analysis.md` |
| `GIST_WORDS` | 3 to 12 | length of a gist | `spec/02-lesson-analysis.md` |
| `EXPLANATION_MIN_FORMS` | 3 | words or forms that make a family an explanation rather than a pair | `spec/02-lesson-analysis.md` |
| `CONTEXT_WORDS` | 5 to 10 | length of a card's context line | `spec/02-lesson-analysis.md` |
| `HOW_TO_TELL` | 2 to 4 | deciding questions in an explanation | `spec/02-lesson-analysis.md` |
| `ANALYSIS_TRIES` | 2 | tries the model gets before a lesson is marked `failed` | `spec/02-lesson-analysis.md` |
| `PRIORITIES` | 1, 2, 3 | 1 breaks meaning, 2 marks non-native speech, 3 polish | `spec/02-lesson-analysis.md` |

## Wiki

| Name | Value | Meaning | Used in |
|---|---|---|---|
| `PLACE_MIN_CARDS` | 3 cards from 2 lessons, or 2 cards and a tutor's explanation | what a new place needs | `spec/08-wiki.md` |
| `SMALL_GROUP_TO_PLACE` | 5 cards | when a small group of words becomes a trainable place of its own | `spec/08-wiki.md` |
| `PLACE_NEIGHBOURS` | 7 | nearest placed cards from other lessons that vote on a new card's place | `spec/08-wiki.md` |
| `PLACE_SURE` | 0.9 | share of the votes that lets code place a card with no suggested place | `spec/08-wiki.md` |
| `PLACE_CANDIDATES` | 3 | places the agent chooses among when code is not sure | `spec/08-wiki.md` |
| `PLACE_LIKENESS` | 0.35 | likeness at which cards without a place form a group | `spec/08-wiki.md` |
| `SLIPS_ON_PAGE` | 5 | newest slips shown in a place's section | `spec/08-wiki.md` |
| `QUOTE_GAP` | 4 words | longest run of words that may be left out of a quote of the tutor | `spec/08-wiki.md` |
| `LABEL_WORDS` | 8 | longest label of a place | `spec/08-wiki.md` |

## Teacher

_As of 2026-12-14. The teacher is the youngest part of the system; these values may change._

| Name | Value | Meaning | Used in |
|---|---|---|---|
| `TASKS_PER_PLACE` | 1 to 3 | tasks of one place in a round | `spec/09-teacher.md` |
| `MIN_PLACES` | 4 | places in a round, at least | `spec/09-teacher.md` |
| `MIN_FRESH` | 3 | fresh lesson slips in a round, when there are that many | `spec/09-teacher.md` |
| `MAX_CHECKS` | 2 | places on a check in one round | `spec/09-teacher.md` |
| `SAY_CAP` | 4 of 12 | `say` tasks in a round until `SAY_TRUSTED` answers of that type have been judged | `spec/09-teacher.md` |
| `SAY_TRUSTED` | 50 | judged `say` answers that lift the cap | `spec/09-teacher.md` |
| `LEARNING_CAP` | 5 | places in Learning at once; a place that falls back enters anyway | `spec/09-teacher.md` |
| `PATH_WINDOW` | 6 | last counted answers that decide whether a place leaves Learning | `spec/09-teacher.md` |
| `PATH_RIGHT` | 5 | of them right | `spec/09-teacher.md` |
| `PATH_MIN_DAYS` | 2 | days those answers must span | `spec/09-teacher.md` |
| `PATH_LAST_RIGHT` | 2 | the last answers that must be right | `spec/09-teacher.md` |
| `PATH_NEW_SHARE` | 0.5 | share of those answers given on phrases new to the learner | `spec/09-teacher.md` |
| `CHECK_1_DAYS` | 7 (the model may choose 7 to 21) | days from entering Checking to the first check | `spec/09-teacher.md` |
| `CHECK_2_DAYS` | 30 (the model may choose 30 to 60) | days from the first check passed to the second | `spec/09-teacher.md` |
| `CHECK_PHRASES` | 2 | right check answers that pass a check; the model may ask for more, at most 3 | `spec/09-teacher.md` |

## Words

| Name | Value | Meaning | Used in |
|---|---|---|---|
| `WORD_BOX_DAYS` | box 1: 1, box 2: 2, box 3: 4, box 4: 7, box 5: 14, long box: 30 | days until the next ask | `spec/07-words.md` |
| `LONG_BOX_MAX` | 120 days | the long box doubles its gap up to this | `spec/07-words.md` |
| `RECALL_BOXES` | 1, 2 | boxes asked as recall from the native language | `spec/07-words.md` |
| `USE_BOXES` | 3 and up | boxes asked as a gap in a sentence | `spec/07-words.md` |
| `NEW_PER_DAY` | 1 to 5 | words that leave box 0 in a day | `spec/07-words.md` |
| `NEW_QUOTA` | 3 frequent, 1 rare, 1 multi-word verb in 5 new words, held as a 7-day average | the mix of new words | `spec/07-words.md` |
| `FRESH_WORD_DAYS` | 7 | words from lessons this recent come first among new words | `spec/07-words.md` |
| `RECENT_LESSON_DAYS` | 14 | a known word this fresh from a lesson starts in box 2, not box 3 | `spec/07-words.md` |
| `MISSES_TO_REST` | 3 in a row | misses after which a word rests | `spec/07-words.md` |
| `WORD_REST_DAYS` | 7 | how long it rests before it starts again with an introduction | `spec/07-words.md` |
| `MORE_WORDS` | 5 | words added by "Five new words" past the daily limit | `spec/04-practice-page.md` |

## Measurement

| Name | Value | Meaning | Used in |
|---|---|---|---|
| `TRAININGS_A_DAY` | 2 by default; onboarding sets it from the learner's minutes | the target sittings a day | `spec/11-measurement.md` |
| `SITTING_GAP` | 30 minutes | answers further apart than this start a new sitting | `spec/11-measurement.md` |
| `SITTING_MIN_ANSWERS` | 10 | answers that make a sitting count | `spec/11-measurement.md` |
| `JUDGMENT_SECONDS` | 6 | time limit of a "right or wrong?" judgment in the monthly check | `spec/11-measurement.md` |
| `HARDEST_MIN_ANSWERS` | 5 | answers a place needs in the week to be named the hardest | `spec/11-measurement.md` |
| `STALE_PLAN_HOURS` | 30 | age of the published plan that triggers a warning | `spec/11-measurement.md` |
| `CHECK_PLACES` | up to 4 | places in one monthly form | `spec/11-measurement.md` |
| `CHECK_HELD_OUT` | 2 per place | the learner's own slips held out of practice for the check | `spec/11-measurement.md` |
| `CHECK_NEW` | 2 per place | new model sentences per place in a form | `spec/11-measurement.md` |
| `CHECK_JUDGMENTS` | 4 per place, 2 correct | timed judgments per place in a form | `spec/11-measurement.md` |
| `CHECK_TAKEN` | 3/4 | share of a form answered that counts it as taken | `spec/11-measurement.md` |

## Smaller numbers

| Name | Value | Meaning | Used in |
|---|---|---|---|
| `REVIEW_SAMPLE` | 12 | model phrases the blind review sees when more are written in one run | `spec/09-teacher.md` |
| `RESERVE_OLD_PER_PLACE` | 3 | seen phrases a place may take on a reserve day | `spec/09-teacher.md` |
| `NEEDS_MIN_OPEN` | 2 | open tasks below which a Learning place asks for phrases | `spec/09-teacher.md` |
| `MARK_TASKS` | 2 to 3 | tasks a lesson mark brings into the first round | `spec/09-teacher.md` |
| `MARK_DAYS` | 14 | days after the lesson a mark stays open | `spec/09-teacher.md` |
| `MARK_FILLERS` | 2 | filler words allowed before the assistant's name | `spec/09-teacher.md` |
| `MARK_CONTEXT` | 4 turns | turns before a mark shown to the model | `spec/09-teacher.md` |
| `PLACE_WEIGHT_TYPE` | 3 | weight of the card type in the placement comparison | `spec/08-wiki.md` |
| `PLACE_WEIGHT_CATEGORY` | 2 | weight of the category | `spec/08-wiki.md` |
| `SECTION_KB` | 10 | largest section of a wiki page | `spec/08-wiki.md` |
| `PAGE_KB` | 48 | largest wiki page | `spec/08-wiki.md` |
| `LEAK_RUN` | 5 words, one uncommon | a run of words that counts as a copy of a check sentence | `spec/08-wiki.md` |
| `LEAK_ORDERED` | 4 words in order, 70% of the check sentence | a near paraphrase of a check sentence | `spec/08-wiki.md` |
| `MARK_MIN_SHARE` | half | an answer with fewer than this share of the target's words is shown unmarked | `spec/05-grader.md` |
| `GAP_SENTENCE_WORDS` | 6 to 30, fewer than 3 commas | a sentence cut from the tutor's quote for the use stage | `spec/07-words.md` |
