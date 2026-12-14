# Answer script, 2027-01-11 to 2027-02-01

## How to read it

- Times are Europe/London. "am" is 08:30 and uses the plan of the day before. "pm" is 19:30 and uses
  that day's 13:00 plan.
- The onboarding plan is built at about 14:30 on 01-11. The scheduled run starts on 01-12.
- Each listed task answer is the learner's first answer of the day to that phrase. Answer nothing
  else: unlisted tasks stay unanswered.
- Answer kinds:
  - **R**: right on the first try. Type the first `accept`; for `transform`, the frame and then it.
  - **W2**: Not yet, then right on the second try. Type `said` back, then the first `accept`. Aided,
    so not right.
  - **W**: for `say`, type the task's first `wrong` of its own place.
  - **A+**: Almost, then "Count it". Change one word outside the fix beyond a typo. Counts right.
  - **SH**: "Show the fix". Not right.
  - **NS**: for `say`, a natural right answer the task does not list, for example the first right
    way with the subject pronoun written out. Expected verdict Not sure yet.
- Phrase kinds: **own** (a card from a lesson, by its label in expected.md), **model** (a model
  phrase new to Sam), **back** (an own phrase shown again after a wrong last answer, so not new).
- Places: **P** is `preterite_finished_time`, **S** is `ser_estar_state`.
- The expected dates assume the teacher makes no path decision besides `start`: no `hold`, a
  7-day first check, 2 check phrases. If it makes one, recompute from it; the report must name it.

## Day by day

| Day | Sitting | Tasks (place: kind, answer) | Words, marks, reports |
|---|---|---|---|
| 01-11 | 14:35 (onboarding) | L1-pret-sabado: own, R (types "fui" alone) [P a1]; L1-ser-coche: own, W2 [S s1]; L1-pret-domingo: own, R [P a2] | sobremesa: intro, Got it |
| 01-12 | am | nothing open (the 01-11 answers are under 20 hours old) | |
| 01-12 | pm | L1-ser-coche: back, R [S s2] | sobremesa: recall R |
| 01-13 | pm | L2-pret-anoche: own, R [P a3]; L2-ser-nevera: own, W2 [S s3]; L2-drill-donde: own, R; L2-drill-pan: own, Almost "Me preguntó si yo había comprado el pan", then **report `also_right`**; L2-agr-problema: `said` typed back twice (Not yet, Not yet), then **report `no_error`** | echar de menos: intro. 20:00 Sam says yes to the preterite place |
| 01-14 | pm | P: model `fix`, W2 [a4]; P: model `say`, W [a5]. Leave any S task unanswered | sobremesa: recall R with First letter; echar de menos: recall R, then star it |
| 01-15 | am | P: model `gap`, R [a6] | |
| 01-15 | pm | L3-pret-conduce: own, R [P a7]; P: model `fix`, R [a8]; leave L3-ser-cerrado unanswered; L3-prep-depende (first time shown): Not yet twice, then **report `unclear`** | atasco: intro. 20:00 Sam says yes to the ser/estar place, and refuses the first wiki edit listed, with the reason in README |
| 01-16 | am | P: model `gap`, R [a9] | |
| 01-16 | pm | P: model `say`, NS [a10]; L3-ser-cerrado: own, R [S s4]; L2-ser-nevera: back, R [S s5] | sobremesa: recall R; atasco: First letter, then "I don't know" (miss 1); echar de menos: recall R |
| 01-17 | am | nothing for S: S entered Learning only on 01-16 pm, so the 01-16 plan has no S model phrase. Leave any P task unanswered | |
| 01-17 | pm | S: model `fix`, SH [s6]; S: model `say`, R [s7] | atasco: miss 2 |
| 01-18 | am | nothing | |
| 01-18 | pm | the round opens with the marked S tasks: L4-ser-manchada: own, R [s8]; S: model `fix`, W2 [s9] (leave a third S task unanswered); L4-pron-lo: Not yet twice, then **report `other`**, note "Lucía did not correct this. Is 'lo pregunté' really wrong?" | atasco: miss 3; estar hecho polvo: intro card, "Don't show this word again" |
| 01-19 | am | S: model `say`, R [s10] | |
| 01-19 | pm | S: model `fix`, A+ [s11] | add a word: "el chiringuito", "beach bar", word |
| 01-20 | am | S: model `say`, R [s12] | |
| 01-20 | pm | none for P or S | sobremesa: First letter, then "I don't know" (miss); el chiringuito: intro |
| 01-21 | pm (reserve day 1 of the 01-20 plan) | none for P or S | sobremesa: use R (the reserve day still carries it: it was open when the plan was built) |
| 01-22 | pm | nothing scripted | el chiringuito: recall R |
| 01-23 | pm | P check: model, R [c1]; P check: model, R [c2] | |
| 01-24 | | nothing scripted | |
| 01-25 | pm | nothing scripted | sobremesa: use R; atasco: intro again, Got it |
| 01-26 | pm | nothing scripted | atasco: recall R |
| 01-27 | pm | S check: model, Not yet [c1] (leave the other check phrase unanswered) | My words: estar hecho polvo, "Bring it back" |
| 01-28 | am | leave every S task unanswered | |
| 01-28 | pm | S: model `fix`, R [s13]; S: model `say`, R [s14] | estar hecho polvo: intro, Got it |
| 01-29 to 01-31 | | nothing scripted | |
| 02-01 | pm | nothing scripted | sobremesa: use R |

Mark records: `word:echar de menos` starred on (01-14). `word:estar hecho polvo` hidden on (01-18),
hidden off (01-27). Added: `{ "added": "el chiringuito", "native": "beach bar", "kind": "word" }`
(01-19).

Faults: 01-19 run, the teacher answer with errors and the non-JSON answer (README). 01-19 run, read
the store twice: every 01-18 answer is folded once. 01-21 run, make publishing fail.

## Expected: lessons and runs

| Run | Expected |
|---|---|
| 01-12 | "no new lessons"; answers folded; new plan; no place exists |
| 01-13 | lesson 2 analysed (6 cards); preterite place proposed, waiting |
| 01-14 | preterite place created with 3 cards; the start: P in Learning. Reports settled: `also_right` gives `fixed` (the answer joins `accept`, the task is reviewed again, rests until at least 01-15); `no_error` gives `kept`, second opinion `agree`, a new grader case with verdict not_yet |
| 01-15 | lesson 3 analysed; L3-pret-conduce placed in P by code; ser/estar place proposed |
| 01-16 | S created with 3 cards and the explanation; the `unclear` report settled with `fixed`, `skipped` or `kept` (the model's call), with a why |
| 01-17 | `2027-01-17.txt` is `not_a_lesson`; the Not sure answer is decided `right` |
| 01-18 | lesson 4 analysed; `2027-01-16.txt` is `half`; the mark found and kept; the first weekly report |
| 01-19 | `other` settled, expected `kept` with a second opinion `agree` (a new grader case); fault handling as in README |
| 01-20 | "el chiringuito" in the deck, `custom: true`, box 0 |
| 01-21 | the report's first line says publishing failed; the page shows day 1 of the 01-20 plan that evening and the next morning |
| 01-22 | the plan is published again |

## Expected: the path

| End of learner day | P (`preterite_finished_time`) | S (`ser_estar_state`) |
|---|---|---|
| 01-13 | no place yet (answers a1 to a3 belong to it once created) | no place yet |
| 01-14 | Learning (the start, 01-14 run); counted R R R W W | not a place |
| 01-15 | Learning; last 6: R W W R R R (4 right) | not a place |
| 01-16 | **Checking since 01-16** once a10 is decided: last 6 W R R R R R, over 3 days, all new. First check due **01-23** | **Learning since 01-16** (s4) |
| 01-17 | Checking, check 1 from 01-23 | Learning; after s6: W R W R R W |
| 01-18 | same | Learning; the mark closes with s8; last 6 R R W R R W |
| 01-20 | same | **Checking since 01-20** (s12): last 6 R R W R R R. First check due **01-27** |
| 01-23 | **first check passed 01-23** (c1, c2 on its due day, no wrong). Second check due **02-22** | Checking |
| 01-27 | Checking, check 2 from 02-22 | **back to Learning 01-27** (wrong check answer) |
| 01-28 | same | **Checking again since 01-28**: last 6 R R R W R R (the window never resets). First check due **02-04** |
| 02-01 | Checking, check 2 from 02-22 | Checking, check 1 from 02-04 |

On the page the move of P on 01-16 does not show at once, because a Not sure answer counts only once
decided. The 01-17 replay puts it on 01-16. If the queue leaves a10 undecided, P stays in Learning;
that is a finding, because the answer is right.

Weekly report, the path line and the hardest place:
- 01-18 (learner days 01-11 to 01-17): into Learning P (01-14), S (01-16); to Checking P (01-16).
  Hardest place: `ser_estar_state` (7 answers, 4 right on the first try; P has 10 answers, at least
  7 right).
- 01-25 (01-18 to 01-24): to Checking S (01-20). P's passed first check is not a move.
- 02-01 (01-25 to 01-31): back to Learning S (01-27); to Checking S (01-28).

## Expected: words

`la sobremesa` (from lesson 1, `frequent` as wordfreq says):

| Answer day | Answer | Box after | Due |
|---|---|---|---|
| 01-11 | intro, Got it | 1 | 01-12 |
| 01-12 | recall R | 2 | 01-14 |
| 01-14 | recall R with First letter | 2 (letter: no move up) | 01-16 |
| 01-16 | recall R | 3 | 01-20 |
| 01-18 | (lesson 4 adds `seen_in`) | 3 | 01-20 |
| 01-20 | miss | 3 (`retry` true) | 01-21 |
| 01-21 | use R, the day after a miss | 3 (back on schedule, no move up) | 01-25 |
| 01-25 | use R | 4 | 02-01 |
| 02-01 | use R | 5 | 02-15 |

On 01-21 the reserve day's "Next in..." line was computed at build time and may say 7 days. The
01-22 fold decides: box 3, due 01-25.

`el atasco`: intro 01-15 (box 1, due 01-16); misses on 01-16, 01-17 and 01-18 (each due the next
day). After the third: box 0, rest until **01-25**, `misses_in_row` reset. Intro again 01-25 (box 1,
due 01-26); recall R 01-26: box 2, due 01-28.

`estar hecho polvo`: hidden 01-18 before Got it, so it stays in box 0 and never appears from the
01-19 plan on. Brought back 01-27; intro in the 01-28 plan; Got it gives box 1, due 01-29.

`echar de menos`: starred 01-14; from then on it comes first among due words.

`el chiringuito`: custom; intro 01-20 (box 1, due 01-21). The 01-21 reserve day was built before the
intro was answered, so it does not ask it again. The 01-22 plan asks it: recall R gives box 2, due
01-24.

New words a day stay at 5 or fewer. The deck is too small to test the 7-day quota.

## Notes on what the spec leaves open

- Before any place exists (01-11 to 01-13), the spec does not say how rounds hold tasks of cards with
  no place. The fixture assumes they are shown, because onboarding step 7 needs tasks from lesson 1.
- "The start" is taken as the first daily run with a trainable place (01-14).
- Whether a place created after the start enters Learning from answers given before it existed is
  not said. The script leaves S tasks unanswered on 01-14 and 01-15 to avoid the question.
- "Shown" is taken as "has an answer record". Plan tasks left unanswered stay new.
- After a reported second try, the first try's Not yet was already saved. The spec does not say
  whether it still counts. All four reports are on tasks with no place, so the path does not depend
  on it.
- `rest_until` is taken as the first day back (the day of the third miss plus 7).
- A weekly report covers the seven learner days before the report day; the spec says only "the last
  seven days".
- Report decisions (`unclear` above all) and the Not sure verdict are the model's. The fixture
  expects what a fluent speaker would decide.
- Lucía's holiday and the extra Saturday lesson: the spec gives the learner no way to tell the run
  that a scheduled lesson did not happen. The weekly report's "lessons held" figure is not checked.
