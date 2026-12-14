# Get Fluent

**Turn your tutor's corrections into daily practice between lessons, for any language you learn
with a tutor.**

You have a lesson. Your tutor corrects you a dozen times. A week later you make the same slips,
because between lessons nothing made you produce the right form again.

Get Fluent closes that gap. It is a practice page on your phone, filled from your own lessons.
After each lesson an AI agent finds your tutor's corrections in the transcript and turns them into
short tasks. You rewrite your own sentences, the page checks your answer at once, and a teacher
brings each slip back until you stop making it.

**This repository is a specification, not an app.** There is nothing to install. You give it to
your own AI agent, and the agent builds Get Fluent for you, for your language and your tutor, then
runs it after every lesson.

## What a task looks like

Your tutor corrected you in the lesson. The next day the slip is on your phone, in the sentence you
actually said:

| Language | You said in the lesson | You write on your phone |
|---|---|---|
| Spanish | Ayer voy al mercado con mi hermana. | Ayer fui al mercado con mi hermana. |
| German | Ich habe gestern nach Hause gegangen. | Ich bin gestern nach Hause gegangen. |
| English | I work here since 2020. | I have worked here since 2020. |

The screen does not name the rule before you answer, because naming it would do half the work for
you. After you answer, the page says **Right**, **Almost** or **Not yet**, marks what differs from
the fix, and shows the rule in one line. After Not yet you get a hint with the rule, never the
answer, and one more try (for fixing and filling a gap; saying a thought has no second try).

Besides fixing your own sentences, you fill a gap, or say in the language a thought given in your
native one. Words your tutor taught come back too: you recall them from your native language, then
use them in a sentence.

## How it works

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="diagrams/lesson-path-dark.svg">
  <img src="diagrams/lesson-path.svg" alt="How a lesson becomes practice: the lesson's transcript goes to your agent's daily run, which makes cards, sorts slips into places in a wiki, writes and checks tasks, and lets the teacher build today's rounds. The day plan goes to the practice page, your answers and reports are saved and come back to the next run, and you get a report of each run.">
</picture>

- **Lessons become cards.** The agent reads each transcript and records every correction, every
  word taught, and clear slips the tutor let pass. Code checks that every quote really is in the
  transcript.
- **Cards are sorted into places.** A place is one narrow thing that goes wrong for one reason,
  such as "the past tense after a finished time". Places live in a small wiki with what your tutor
  explained, in your tutor's own words.
- **Tasks are checked before you see them.** The page's own grader plays every task with its
  answers, and a second model, which sees only what you will see, tries to solve it (every task from
  your lessons; a sample of the teacher's new sentences when it writes many at once). Unfair tasks go
  back. If one still reaches you, you report it from the answer screen.
- **A teacher plans each day.** A model chooses which places you practise, within rules that code
  enforces. Each place moves along a path you can see: Learning until 5 of your last 6 first
  answers are right (over two days or more, the last two right, half on new sentences), then two
  checks on sentences you have never seen, then Known.
- **No model judges an answer on the screen.** Plain code grades every answer, the same way every
  time. A free answer to "say it" that the grader cannot place waits for the agent's judgment in
  the next daily run.

The whole system on one page: [spec/01-overview.md](spec/01-overview.md).

## What you need

1. **Lessons with a tutor and a transcript of each, with the speakers kept apart,** so the agent can
   tell your lines from your tutor's. Any recorder that can export text that way works.
2. **Your tutor's agreement** to record the lessons and analyse them with AI
   ([docs/privacy-and-consent.md](docs/privacy-and-consent.md)).
3. **An AI agent that can build and run software for you.** The default path is Claude: Claude Code
   or the Claude desktop app, signed in to your Claude account. The practice page then lives on
   claude.ai under your account. Other agents and hosts can take each role
   ([spec/06-daily-run.md](spec/06-daily-run.md)).
4. **A place for the daily run:** your computer, on at a set time each day, or the cloud, which is
   still being tested.

You do not need to program. The agent does every technical step and explains it.

## How to start

1. Make an empty folder for your lessons, keep it private, and open it in your agent.
2. Say: *"Build Get Fluent for me from the specification at <this repository>. Start with
   SPEC.md."*
3. The agent builds it stage by stage, checking each one. That takes a good while. Then it sets you
   up in a conversation of about 20 to 30 minutes: your languages, your tutor's agreement, your last three to five lessons,
   your first places, your first practice, reminders if you want them, and the daily run.

### Where things live

| What | Where |
|---|---|
| Your lessons, cards, words and progress | your private folder |
| The practice page and your answers | the page host you chose; by default claude.ai, under your account |
| Reminders | a calendar event, a message to your phone, both or none: you choose |
| The daily report | at the end of every run, and in your folder as `reports/<date>.md` |

## The research behind the design

Two research passes stand behind the design: a deep pass over 22 sources in June 2026, with every
key claim checked by three independent votes, and a pass over studies from 2015 to 2026 in October.

| Research finding | Sources | What Get Fluent does |
|---|---|---|
| Persistent errors are a gap in automatization; the lever is a large volume of production | DeKeyser; DeKeyser & Suzuki 2025; Swain 1985 | Every task asks you to produce the correction, typed or dictated. No multiple choice. |
| A form is learned when the learner notices the gap themselves | Schmidt 1990 | No rule, topic or place before the answer. You find the slip; the rule appears after. |
| Mixing error types beats practising them in blocks | Nakata & Suzuki 2019; Pan et al. 2025 | Every round mixes at least four places. |
| Detailed automatic feedback beats "right or wrong" | Van der Kleij et al. 2015; Ngo et al. 2024 | The answer screen marks what differs, gives the rule in one line, and "why" on request. |
| One retry after a hint with content helps; a ladder of hints is not supported | McDonough 2005; Loewen 2005 | After Not yet: a hint that names the rule without the answer, and one more try. |
| Practise in the conditions of real use | Morris, Bransford & Franks 1977; Segalowitz & Lightbown 1999 | Dictated answers are accepted, so you can practise by speaking. |
| Grammar spacing: short gaps for an early skill, longer gaps for retention | Suzuki 2017; Bird 2010; Serrano 2022 | A place is practised over days until it holds, then checked after one to three weeks and again after one to two months. |
| Two error-free sessions predict durable knowledge | Serfaty & Serrano 2024 | A place is Known after two checks, each all right. |
| Practise the structure in a new sentence, not only the old one | DeKeyser | The teacher asks for new sentences for each place; checks use only sentences you have never seen. |
| LLMs grade short answers unreliably and over-correct | Fang et al. 2023; Davis et al. 2024; Chamieh et al. 2024 | Plain code judges every answer on the screen. Models write and review tasks, behind checks. |
| Recall from the native language builds productive vocabulary; multi-word chunks predict fluency | Nation; Lewis 1993; Webb, Yanagisawa & Uchihara 2020; Uchihara et al. 2022 | Words are recalled from your native language, then used in a sentence; chunks are units of the deck. |
| Transfer of that training into speech has not been shown | Webb, Yanagisawa & Uchihara 2020 | Words are measured by recall without a hint; use in speech is not measured yet. |
| Expanding gaps are no better than equal gaps | Kim & Webb 2022; Latimier et al. 2021 | Word boxes with growing gaps stay because you can read them, not because the gaps grow. |
| Modern schedulers (FSRS) need less history but show no learning gain over simple boxes | October 2026 pass | Boxes for words. Every answer is kept, so a scheduler can be fitted later. |
| Response time shows automatization, but its variability is disputed for grammar | Segalowitz; Hulstijn et al. 2009; Suzuki, Maie & Hui 2025 | Not measured: after a miss you may stop to write examples, so the time says nothing about recall. |

Where the design rests on use rather than studies, what the second pass corrected, what we chose
not to do, why not just ask a chatbot, and all sources: [docs/research.md](docs/research.md).

## Repository map

| Path | What it holds |
|---|---|
| `SPEC.md` | the entry point for the agent that builds Get Fluent |
| `spec/` | one file per part: overview, lesson analysis, tasks and checks, practice page, grader, daily run, words, wiki, teacher, onboarding, measurement |
| `contracts.md`, `parameters.md` | every data structure, every number |
| `prompts/` | the texts the agent gives the model |
| `profiles/`, `grader-cases/` | everything that depends on the language; English and Spanish so far |
| `acceptance/` | invented lessons and answers to test a build end to end |
| `docs/` | decisions, research, what is not in the spec, privacy and consent, how it was built |
| `diagrams/` | the diagram on this page, in a light and a dark version |
| `CONTRIBUTING.md`, `.githooks/` | rules for changing the spec, and a privacy guard |

## Who made this

I'm Daria Vedernikova, a Head of Product. I built Get Fluent with Claude Code, without a
development team: I decided what to build and why, and Claude wrote the code. My own build runs
every day for my lessons; this spec describes it, and the story lists where the two differ. How it
was built, including what broke: [docs/story.md](docs/story.md).

## License

The texts are under CC BY 4.0; what goes into the tool you build (contracts, parameters, prompts,
profiles, grader cases, acceptance files) is under the MIT License. Details:
[LICENSE-docs.md](LICENSE-docs.md).
