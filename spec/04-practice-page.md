# 04. Practice page

The one place the learner practises: a single web page, phone first, that works in any browser and
can be added to the home screen. It carries the day plan inside it, grades every answer on the
device, and saves answers to a store the daily run reads back (`spec/06-daily-run.md`).

The page never calls a model. Every verdict on the screen comes from the grader (`spec/05-grader.md`).

## Principles

- **One card at a time.** One task or word per screen, one action per screen.
- **No hint before the answer.** No topic, no rule name, no place before the learner answers.
  Finding the slip is part of the task. (Exception: a gap that hides a content word shows its base
  form in brackets, because that names the word, not the rule.)
- **Feedback with content.** After the answer: the verdict, what differs, the rule in one line,
  and "why" on request.
- **No streaks, no timers.** The page does not count days in a row and does not measure how long
  an answer took. The only time limit is in the monthly check's judgments.
- **It works offline.** Without the store it still grades from the day plan inside the page; it
  just cannot save, and it says so.

UI copy below is in English, as in the author's build. Write it in the profile's `ui_language`.

## Opening the page

1. "Preparing today's practice…" while the page reads the store.
2. **Which day.** The plan holds today and reserve days (`contracts.md`, section 8). The page takes
   day k, where k is the number of whole 24-hour periods since `built`, never past the last day.
   With a daily run at midday, that evening and the next morning are one practice day.
3. **What is done.** An item is done for the day when it has an answer since the later of the
   day's start (`built` plus k days) and `DONE_WINDOW` ago. Hidden words are never shown.
4. If a monthly check is due and not finished, the check's intro comes first, with Start and Later
   (`spec/11-measurement.md`). Later goes to practice; the check offers itself again next time.
5. Otherwise the first round that still has an open item starts.

## Rounds

- A round is one sitting: its tasks first, in the plan's order, then its words, shuffled on every
  visit. Only open items are shown.
- The regular rounds of the day come first (`ROUNDS_A_DAY`). Spare rounds appear only when the
  learner asks for one more.
- The header counts "N of M" for the round, then "Done".

**End of a round.** Title "Round done" while a regular round remains, else "Done for today".

- A score line: "X of Y mistakes fixed (N on the second try) · X of Y words recalled". Reported
  tasks and word introductions are left out.
- The places practised in this round.
- "Worth remembering": the one-line rule of every task missed or fixed only on the second try.
- "Words to review": the words missed, with their translation.
- Buttons: "Next round" and "I'm done" while a regular round remains; otherwise "I'm done" and, if
  there is one, "One more round". Links: "Go again" (the same items once more) and "My path".

**"I'm done":** "See you next time. Your answers are saved. You can close this page.", with links to
the next round, one more round, and the path.

**Everything done before this visit:** "Today's practice is done", with "One more round" when
spare rounds are left and "Repeat a round". Repeated answers are saved but change nothing: only
the first answer of a day to an item counts (`spec/07-words.md`, `spec/09-teacher.md`).

## A task, before the answer

The screen shows the date of the lesson it came from (for a task from a lesson), the context line,
a label and the prompt:

| Type | Label | Prompt | Field placeholder |
|---|---|---|---|
| `fix`, the learner's phrase | "You said" | the sentence with one slip | "The fix: a word or the whole sentence" |
| `fix`, a model phrase | "Fix it" | the sentence with one slip | same |
| `transform` | "Report it", or the drill's own label | the tutor's sentence, then the frame and "…" | "<frame> …" |
| `gap` | "Fill the gap" | the sentence with the blank and the word in brackets | "The missing word or words" |
| `say` | "Say it in <language>" | the thought in the native language | "Type or dictate it in <language>" |

Controls: **Check**, and a link **Show the fix** ("Show a right way" for `say`). Enter checks; a
line break is never needed. The learner may type or dictate: the grader is built for both.

## A task, after the answer

**First answer Not yet, and the task has a hint (not `say`):** "Not yet", the hint box, "Try once
more." The answer stays in the field, the button becomes "Check again". The second answer is final
and counts as aided. Almost gets no second try.

**The answer screen** shows, in this order:

1. The verdict: "Right", "Right on the second try", "Almost", "Here it is" (after Show the fix),
   "Not sure yet", "Not yet".
2. What is off, when the grader names it: for `say`, the named mistake ("one finished event:
   preterite, not imperfect"), or for an answer it cannot judge, "I don't know this way of saying it
   yet. It will be checked before your next practice." For an Almost on a `fix`, what is still off.
3. "You typed:" with the differences marked. An answer with fewer than half the target's words is
   shown unmarked.
4. "The fix" (or "A right way"): words the fix adds highlighted, words it removes struck through.
5. "The tutor said", when the task has the tutor's own wording.
6. "Remember": the one-line rule (`point`).
7. The place's line: where this answer moves it on the path (see "My path").
8. "Why", collapsed, opens on tap.

**Almost.** "Count it" and "Be strict" (not for `say`: there Almost means the learner slipped on
another place, and it is never counted as right). The answer is saved when the learner chooses.

**Show the fix** saves the verdict `shown`, not accepted.

**Report this task.** On the answer screen of every task with a list of right answers. Reasons:
"My answer is right too" (only when the learner typed an answer that was not Perfect), "Unclear what
to fix", "There is no mistake", "Something else" (opens a note). After sending: "Thanks. This answer
does not count, and the task is set aside until it is fixed." The answer is saved as `skipped` and
leaves the round's score. What happens next is in `spec/03-tasks-and-checks.md`.

## A word

| Stage | Box | The screen | Answer |
|---|---|---|---|
| intro | 0, never met | "New word": the word, its translation, part of speech, definition, the tutor's sentence with the word in bold; "Got it" | saved as `seen` |
| recall | 1 to 2, or 0 when met before | "How do you say it in <language>?" with the translation large; without a translation, "Which word is it?" with the masked definition | typed |
| use | 3 and up | "Which word fills the gap?" with the gap sentence; without one, the masked definition | typed |

**Aids**, before answering: **Meaning** (the translation; free; not on a card that already shows
it), **Definition** (the definition with the word masked; free; not on a card that already shows
it), **First letter** (the first letter of each word and the length, as "e····, 7 letters"; marks
the answer as aided). "I don't know" appears only after an aid: it shows the word and counts as a
miss.

**After the answer:** the verdict, "You typed:", the word, its translation, the tutor's sentence,
and a line that says when the word comes back ("Back tomorrow", "Next in 4 days"). The plan
carries the text for each possible verdict, so the page needs no one to compute it. A word met
again in the same visit says "Practice round. Only the first answer of the day moves a word."

- Almost: "Count it" or "Be strict".
- Not yet: "Count it as known" (toggles with "Actually, I didn't know it"), for a typo the grader
  could not forgive. The answer is saved with `flipped`.

**Star.** A star on the intro card and on the answer card: "Keep this one close". A starred word
comes first among due words and among new ones (`spec/07-words.md`).

**Hide.** "Don't show this word again" on the intro card and the answer card. "Removed. You won't
see it again." with Undo.

**Five more.** When the day's new words are done, "Five new words" offers `MORE_WORDS` more from
the day plan's extra words, past the daily limit.

## My words

A list of the learner's words, reached from the end-of-round screen and the "done" screens:

- every word with its translation and its box, searchable;
- a star per word, to set or unset;
- hidden words in their own list, each with "Bring it back";
- **Add a word:** the word, its meaning in the native language, and whether it is a word or a
  phrase. It is saved to the store and enters the deck at the next daily run as the learner's own
  (`custom`), past the intake criteria; the agent fills what is missing (`spec/07-words.md`).

## My path

The teacher's view of the places (`spec/09-teacher.md`), from the end-of-round screen:

- A line on how it works: "A place moves on after 5 right first answers of the last 6, then two
  checks on new sentences." (numbers from `parameters.md`).
- **Learning:** each place with dots for its last counted answers, or "no answers yet".
- **Checking:** each place with "Check N from <date>", by date.
- **Known:** each place with "Since <date>".
- "N more places wait for room in Learning."

The page rebuilds the path on the device from the copy in the day plan plus the day's answers, so
the line after an answer can say what just moved.

## Storage

The page writes records to the store (`contracts.md`): answers (section 9), reports (section 10),
word marks and added words (section 11).

- One record at a time, in order. A failed write is retried once after a short wait.
- A save line at the bottom: "Connecting to your progress…", "Your answers are saved.", "Saved.",
  "This copy does not save answers.", and in red "The last answer was not saved. It still counts on
  this screen."
- An answer is saved when it is decided: at once for Right and Not yet, after Count it or Be strict
  for Almost, at once and as not accepted for a `say` Almost or Not sure, on Next for a word whose
  verdict the learner may flip.
- The page never stores how long an answer took.

## Guards

- **Native script.** An answer with letters of the learner's native script (the profile's
  `native_script`) is not graded: "Letters of your keyboard's other language. Switch the keyboard
  and try again." This catches answers typed with the wrong keyboard layout.
- An empty answer does nothing.
- An answer to a reported task, a shown fix, a `say` answer judged Almost, and every answer after
  the first of the day to the same item do not count as right on the path. A `say` answer judged
  Not sure counts once the daily run decides it (`spec/09-teacher.md`); until then the page's copy
  of the path leaves it out.

## Why it works this way

- **One surface.** Practice on two devices split it and repeated tasks; the author moved
  everything to this page.
- **No label before the answer.** A topic shown before the answer named the fix, and even primed
  over-correction: after a "missing word" label, an extra word appeared where none was needed.
- **Second try only after Not yet, with a hint that holds no answer.** One retry after a hint with
  content is supported by research; a ladder of several hints is not (`docs/research.md`).
- **Count it / Be strict.** The grader is strict on the words of the fix and forgiving elsewhere,
  but it cannot know every near miss. The learner decides, and the choice is recorded.
- **No streaks.** The author removed the streak: it rewarded the count, not the practice.

## Ready when

- With a day plan built at 13:00, the page shows day 0 until 13:00 the next day, then day 1, and
  never past the last day.
- A round shows only open items; reopening the page continues where the learner stopped.
- Every verdict path above saves the answer contract with the right `verdict`, `accepted`,
  `aided`, `attempt` and `flipped`.
- A star, a hide, an undo, a "bring it back" and an added word each reach the store and come back
  from it in the next daily run.
- Without a store, the page grades every item and shows "This copy does not save answers."
