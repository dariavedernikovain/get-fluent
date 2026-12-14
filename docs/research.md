# The research behind the design

## Where the ideas come from

A learner who takes lessons with a tutor usually knows the rule and still breaks it when speaking.
Skill acquisition theory describes that stage: knowledge starts as declarative ("I know the rule"),
becomes procedural, and becomes automatic only through a long tail of practising the action itself.
What such a learner needs is a large volume of production, and an hour with a tutor once or twice
a week cannot supply it. A form is learned when the learner notices the gap between what they said
and the target, and pushing learners to produce is what exposes that gap.

## Two research passes

- **June 2026:** a deep pass over 22 sources. The 25 key claims were each checked adversarially by
  three independent votes, and five were dropped as overstated.
- **October 2026:** a fresh pass on studies from 2015 to 2026, because the June sources were mostly
  older and missed the LLM era. Three angles: grammar practice, feedback and LLMs, and vocabulary
  with how to measure progress for a single learner.

## From finding to decision

The table of findings and the decision each led to is on the main page:
[README.md](../README.md#the-research-behind-the-design).

## Where the design rests on use, not on studies

- **The teacher decides what to practise.** In the author's use, practice scheduled by rule boxes
  showed neither meaning nor progress, and the learner wanted the model to choose. The path and its
  checks keep that choice honest.
- **Fresh phrases.** A round takes only phrases the learner has not seen, so a right answer is not
  memory of one sentence.
- **The learner's own slips as material.** Generated scenarios felt artificial; real slips did not.
- **No label before the answer.** A label named the fix and even primed over-correction: after a
  "missing word" label, an extra word appeared where none was needed.
- **Two rounds a day, more on request.** The author's own rhythm. Practice started mostly at times the
  learner chose, not at reminders.

## What the second pass corrected

- The first plan had a four-step hint ladder. Only one retry with a meaningful hint is supported.
- "Expanding intervals beat equal ones" was refuted.
- "Use the variability of response time as the measure of automatization" is disputed and depends
  on the learner's stage.
- "About three days between repetitions for grammar" became "short for an early skill, long for
  retention", so the path ends in checks weeks apart.
- On language apps nothing changed: there is no independent evidence on accuracy in free speech,
  and most studies of the large apps were written or funded by the companies themselves.

## What we chose not to do

- **Starting places one at a time at random points** (a multiple-baseline design for a single
  learner). It would show what caused an improvement. Starting them together is simpler; the cost
  is a trend instead of proof.
- **Minimal edits with a "why" for each edit** when the lesson is analysed, although one study saw
  correct explanations rise from 40% to 92% with it (Song et al. 2024).
- **Logging whether an answer was typed or dictated.** A simpler guard handles the worst case: an
  answer typed in the wrong keyboard layout is not graded.
- **Five to seven retrievals of a new word on its first day** (Nakata 2016).
- **A short block of one place before mixing** for a brand-new place (Suzuki & Sunada 2020).

## Why not just ask a chatbot

- AI conversation partners help fluency, vocabulary and confidence, but studies do not show gains
  in **grammatical accuracy** (Hou & Min 2025; Wang, Bibauw et al. 2026). Accuracy is exactly what a
  tutor's corrections are about.
- As graders, LLMs over-correct and are weak on agreement and tense (Fang et al. 2023; Davis et al.
  2024), and they judge short answers unreliably (Chamieh et al. 2024).
- Handing out answers can hurt learning: in a field study in mathematics, students whose GPT tutor
  gave answers scored 17% lower on the exam, while a version that only gave hints did no harm
  (Bastani et al. 2025).
- A chatbot does not remember what the tutor corrected last Tuesday, and it waits for the learner
  to start. Get Fluent has today's rounds ready.

## Sources

Many sources were checked through their abstracts, and some numbers come from preprints.

**Theory.** Anderson (ACT-R); Krashen (1980s); Swain (1985); Schmidt (1990); DeKeyser (1997);
DeKeyser & Suzuki (2025), skill acquisition theory in *Theories in Second Language Acquisition*,
4th ed.; Morris, Bransford & Franks (1977); Segalowitz & Lightbown (1999); Hulstijn et al. (2009).

**Grammar practice and spacing.** Suzuki (2017); Bird (2010); Rogers (2015); Serrano (2022); Serfaty
& Serrano (2022, 2024); Nakata & Suzuki (2019); Suzuki & Sunada (2020); Pan et al. (2025); Suzuki,
Maie & Hui (2025).

**Feedback.** Lyster & Ranta (1997); Mackey & Goo (2007); Lyster & Saito (2010); Li (2010);
McDonough (2005); Loewen (2005); Van der Kleij et al. (2015); Ngo et al. (2024), *ReCALL*.

**LLMs in language learning.** Fang et al. (2023); Davis et al. (2024); Chamieh et al. (2024); Song
et al. (2024); Hou & Min (2025), *ReCALL*; Wang, Bibauw et al. (2026); Bastani et al. (2025), *PNAS*.

**Vocabulary.** Nation; Lewis (1993); Nakata (2016); Webb, Yanagisawa & Uchihara (2020), *Modern
Language Journal*; Kim & Webb (2022), *Language Learning*; Latimier et al. (2021); Uchihara et al.
(2022); Saito (2020); Reddy et al. (2016).

**Agents and workflows.** Anthropic, "Building effective agents" (December 2024); Simon Willison on
agents (September 2025); Harrison Chase, "Introducing ambient agents" (January 2025).
