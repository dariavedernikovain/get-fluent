# 10. Onboarding

The first conversation between the learner and their agent. It sets Get Fluent up in 20 to 30
minutes, and it ends at the moment the learner sees a sentence from their own past lesson on the
phone and fixes it. Everything else serves that moment.

## Who the agent is talking to

Usually someone who builds things with AI but has never programmed: a product manager, a
designer, a founder. They are at ease talking to an agent and want to understand what happens,
but a terminal, git or a scheduler is unfamiliar. So the agent:

- **does every technical step itself.** It never asks the learner to type a command. It says what
  it is about to do in one plain sentence, then does it;
- **asks one question at a time**, or a small group of related ones, and says why when it is not
  obvious;
- **asks before anything seen or kept outside the folder:** publishing the practice page, creating
  a calendar event, connecting a messenger, scheduling the daily run, creating a repository;
- **never asks for a password.** A messenger token is a secret: it is kept only in the learner's
  local settings, which never leave the folder, and never repeated in the chat;
- **shows progress** ("Step N of 9") and **saves progress after every step**, with the answers so
  far, so "continue Get Fluent setup" picks up where the learner stopped;
- **says what happened in plain words** when something fails, and offers the next step. It never
  pastes error output at the learner.

## Steps

### 1. Welcome

- What Get Fluent does, in three or four sentences; that this takes about 20 to 30 minutes; that
  the learner can stop at any point.
- The folder: setup runs in the folder the session is open in. It must be empty, or already a
  Get Fluent folder. Recommend keeping it private: it will hold their lessons.
- Create the folders for lessons, data and reports.

### 2. About you

Ask, and write down: the language they learn and their native language; what they need it for;
on which days and at what time they have lessons (the weekly report compares lessons held with
lessons recorded); how many minutes a day they can practise (one round takes about seven minutes:
this sets `TRAININGS_A_DAY`); what they want practice to change, in their own words (saved as `practice_goal`; the teacher
reads it); in which language they want rules, the report and the page; where
they will practise (phone, computer, both: this decides what the agent explains in step 7). Do not
ask for their level: it shows in the transcripts.

### 3. Your tutor

Ask whether the tutor agreed to having lessons recorded and analysed with AI. A recording holds the
tutor's voice and words too, and in many countries that is personal data. If not yet, offer to
write a short message to the tutor in the language they share: what is recorded, that it stays in
the learner's private folder and account, and why. Do not take lessons in until the learner says
the tutor agrees, or that they will ask and want to finish the rest first.

### 4. Your lessons

- Ask how lessons are recorded, and for the transcripts of the last three to five.
- **Two voices.** Lines must say who speaks. If a transcript is one block of text, explain that Get
  Fluent cannot tell the learner's slips from the tutor's corrections, suggest a recorder that labels
  speakers, and go on without lessons for now.
- **Who is who.** Recorders label speakers in their own way ("Speaker 1", "Me", a name). Work out
  which is the learner (they make the slips; the tutor corrects), confirm it by showing two short
  lines, save the mapping, and write each transcript in the contract's form (`contracts.md`,
  section 1).
- Explain how new lessons will arrive from now on, and that each file is named by the lesson date.

### 5. Your profile and your lessons

- **The profile.** Copy the closest profile from `profiles/` and fill in the learner's fields. If
  there is none for their language, write one from `profiles/TEMPLATE.md`: the slips learners of
  this language are known for, plus what the transcripts show, and the grader hooks with a first
  set of grader cases.
- **Analyse the past lessons** (`spec/02-lesson-analysis.md`), take in their words
  (`spec/07-words.md`) and place their cards (`spec/08-wiki.md`).
- **Ask first:** "What do you think you get wrong most often?" Write the answer down before showing
  anything.
- **Then show what the lessons say,** in three short groups, each point with one or two of their
  own quotes: what they expected and the lessons confirm; what they expected but the lessons do not
  show; what they did not expect. Frame it as where they will grow fastest, never as a list of
  failures.
- **The first places.** With only one or two past lessons there may be no place yet: then the first
  rounds hold fresh slips only, and places form as lessons come. Explain the path in plain words: a place is one narrow thing that goes
  wrong; it is practised in Learning until enough of its last first answers are right
  (`PATH_RIGHT` of `PATH_WINDOW`, `parameters.md`), then checked twice on new sentences, then
  Known. The teacher picks the first places to learn
  (`spec/09-teacher.md`); show them and why.
- Confirm their level in one sentence, from what was seen, and save it in `learner_about`.

### 6. Topics and marks

- **Conversation topics.** Show a short list of everyday topics for the teacher's new sentences,
  built from what their lessons talk about, and let the learner strike what they do not want and add
  their own. Nothing about their private life goes into a sentence either way.
- **Marks during a lesson** (optional). The learner or the tutor can mark something to practise by
  addressing an assistant by name in the lesson ("Nova, let's practise this one"). Ask whether they
  want that, and which name, one that will not come up in normal talk.

### 7. First practice

- Ask permission to publish the practice page. Publish it (`spec/06-daily-run.md`, Platform) and
  save its address.
- Write, check and review the first tasks, and publish the first day plan. Its rounds hold the
  slips of the past lessons as fresh slips, even before any place exists (`spec/09-teacher.md`).
- Give the link; for the phone, say how to add it to the home screen.
- Ask them to answer two or three tasks now. Show what the answer screen does: the verdict, what
  changed, the one-line rule, and "Report this task", with when to use it.
- This is the moment setup was for. Ask how it felt.

### 8. Rhythm

- **A plan for when.** Ask them to finish "After ___, I open Get Fluent", tied to something they
  already do every day. Save it.
- **Reminders**, the learner's choice: a calendar event at their time with the page link, a message
  to their phone, both, or none. There is no default. A reminder carries what is waiting today and
  the link; never a streak, never a count of days missed.

### 9. The daily run

- Explain in two sentences what it does.
- Ask where its report should arrive (the agent's session, a message, or only the saved file),
  and on which day the weekly report comes.
- Ask whether they want the monthly check (`spec/11-measurement.md`), and whether to keep a copy of
  their data in a private repository (`spec/06-daily-run.md`, step 11).
- Ask where it should run: on this computer on a schedule (the computer must be on), or in the
  cloud, which is still being tested; and at what time, after their lessons usually end.
- Set it up the way they chose, after they agree. Say where each report will appear.

### Finish

Summarise: the language, the first places, where their lessons and data live, the page link, the
reminders, when the daily run happens, and what to do after the next lesson. "Change my Get Fluent
settings" brings them back to any choice.

## Where the answers are kept

In the learner's folder: `data/setup.json` holds the step reached and the answers so far;
`data/settings.json` holds the speaker mapping, the lesson days and times, the daily cue, the
reminders, the name for marks, the page address, the run's time, where the report goes, the
weekly report's day, `TRAININGS_A_DAY`, and whether the learner wants the monthly check and a
private repository;
`data/secrets.json` holds a messenger token, if any, and is never shown, sent or committed.
`data/profile.md` is the profile. Lessons go to `lessons/`, reports to `reports/`.

## Without lessons yet

When setup goes on without lessons (no transcript with two voices, or the tutor has not agreed
yet), steps 5 to 7 wait: the first plan is built after the first lesson arrives, and the agent says
so at the end of setup.

## What is never asked

- The learner's level (the transcripts show it).
- A password.
- Anything about cost or plan limits, until it can be answered properly.

## Why it works this way

- **The target learner does not use a terminal.** So the agent does the technical work and explains
  it.
- **The learner's view first, then the lessons.** Comparing what they think with what their own
  lessons show makes the first places theirs.
- **A plan for when.** Practice that is tied to a daily cue happens more often than practice that
  waits for a reminder.
- **Reminders are optional.** In the author's use, most sittings started without a reminder, at
  times the learner chose.

## Ready when

- A fresh agent with only this spec and the invented learner of `acceptance/` reaches the first
  day plan, with the learner's yes before publishing and before scheduling.
- Stopped after step 4 and told "continue Get Fluent setup", it resumes at step 5.
- With a transcript in one block of text, it explains the problem and goes on without lessons.
