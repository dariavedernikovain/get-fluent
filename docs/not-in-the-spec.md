# Not in the spec

What Get Fluent deliberately does not have, so that an agent building it does not add it back.
Each line says why. Some of these exist in the author's own build; they are left out of v1 because
they are young or personal.

## Left out by design

- **Rule boxes and a monthly rule review.** The author's build once scheduled practice by rule,
  with boxes of growing gaps and a monthly review screen. The learner never opened the review and
  saw no progress in the boxes. The teacher (`spec/09-teacher.md`) replaced them; one selector is
  simpler than two.
- **A second site on the computer.** Practice on two surfaces split it and repeated tasks.
  Everything is on the one practice page, which works on any device.
- **A topic or rule label before the answer.** It named the fix and even primed over-correction.
- **A ladder of hints.** One retry after a hint with content is supported by research; several
  hints in a row are not.
- **Measuring answer time.** After a miss the learner may stop to write examples of the rule, so
  the time says nothing about recall.
- **Streaks and counts of days in a row.** They reward the count, not the practice.
- **A model judging an answer on the screen.** Models grade short answers unreliably. The grader is
  plain code; only `say` answers that match nothing known wait for the agent's judgment later.
- **Scenarios generated around the learner's interests** as practice material. They felt
  artificial; the learner's own slips did not.
- **Practising slips the tutor let pass that are only a choice of words** (`agent_noticed: library`
  in the profile): the sentence is grammatical, so there is nothing to look for.
- **The share of deck words used in speech** as a measure of progress.
- **A paid model API.** The model runs inside the agent's own session.

## Out of v1, may come later

- **A chat bot that answers questions** about what the tutor explained, from the wiki.
- **Word origins** (etymology) shown after a word's answer.
- **Counting correct speech** in lessons: how often the learner used a form right, per place, as
  evidence that a place is learned in real speech.
- **Cloud runs** with no computer on, from a private repository: possible, still being tested.
- **A modern scheduler for words** (such as FSRS). Every answer is kept, so one can be fitted later.

## Choices of one learner, available as settings

- **No tasks on articles.** The author took them out of practice; `practice_exclude` and
  `excluded_fix_words` in the profile do the same for any learner and any class of words.
- **Reminders.** None by default; the learner chooses a calendar event, a message, both or none.
