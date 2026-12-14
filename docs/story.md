# How Get Fluent was built

Get Fluent began as one learner's practice tool: mine. I am a Head of Product, and I built it with Claude Code, without a development team. I decided what to build and why. Claude wrote and ran the code. This page is about the decisions: the problem, the design, the gates, what broke and what changed, how I measure it, and how the tool became this specification.

*December 2026. Written from my own use. Every example sentence is invented.*

## In short

- **Problem.** My persistent mistakes are production mistakes: I know the rule, and I still break it when I speak. And between lessons I mostly did not practise. So the goal is daily practice, not a smarter trainer.
- **Design.** A model where judgment is needed, code wherever a check is possible, and the learner where a wrong call is expensive. The verdict on the screen comes from plain code.
- **Gates.** A deterministic grader, a replay of every task through that grader, a blind reviewer with no tools, and settled complaints that become grader cases.
- **Incidents.** Lesson records used as exam items, a hint that gave the answer away, a plan that did not reach the phone for five days, and lessons lost to recorders that wait for a click.
- **Measurement.** A monthly check on sentences I never practised, a weekly report of plain facts, and three measures I dropped because they said nothing about progress.
- **What came next.** Rule boxes gave way to a teacher that composes rounds by places, with a wiki of places as its memory. Both have run only since early December 2026. Then I chose to publish a specification instead of a plugin.

## Who does what

**Me:** the goal and the constraints, the research questions, every design call, approval of every visible change from a screenshot, the calls only I can make (what counts as a lesson, whether a disputed task is fair, what the wiki says), and labels of fair and unfair tasks, so the reviewer has a benchmark.

**Claude Code:** all of the code, the research passes (with an adversarial check of each claim), diagnosis of incidents from the data, and the daily scheduled run.

**The working agreement:** Claude proposes and measures, I decide. Nothing visible ships without a screenshot first. Anything public, like this repository, is published only after I have read the final text.

---

## 1. The problem

### Mistakes I know but still make

Lesson after lesson, my tutor corrected the same few things. When I saw the right form written down, I recognised it at once. The knowledge was there. What broke was producing it in real time, under the load of a conversation. The research reads this as a gap in automatization, and the lever is a large volume of production (`docs/research.md`). So the tool asks me to produce the fix, not to pick it.

### Practice that did not happen

The second problem was me. Before the redesign I rarely practised between lessons. For six weeks the paid API behind the trainer worked perfectly, and I still barely opened it. The blocker was not the infrastructure. What held, when anything held, was a small dose every day, not a big session once a week.

The last barrier was the device. The trainer lived in a browser tab on my laptop, and when I open the laptop, other work is waiting. Practice had to move to the phone.

### The goal

**Daily practice between lessons.** In three months the result should be visible without the app: fewer of my typical mistakes in lessons, and a wider active vocabulary.

The product rule that follows: every feature is judged by one question, *does it make practice tomorrow more likely?*, and not by *does it make the trainer smarter?*

---

## 2. Who decides each step

In my build a lesson ends before noon, and a script copies its recording into the lessons folder. At 13:00 a scheduled Claude task turns the lesson into cards, writes practice tasks, checks them, folds in my answers, and builds the plan for today and a few reserve days. The plan is published inside the practice page, a private page on claude.ai. I practise in short rounds on the phone, and the next run starts from my answers (`spec/06-daily-run.md`).

### Agent or workflow?

My working test: **can you draw the flowchart before the run?** If yes, it is a workflow. If the flowchart only appears in the log afterwards and differs every run, it is an agent. For each step I asked who sets the order, who acts inside the step, and who says pass or fail.

**The daily run is an agent on a short leash.** The order is a recipe in prose, and in my build almost every step names its script. Claude does the work that needs judgment: it finds the tutor's corrections in a transcript, writes tasks, settles my reports and, since December, proposes what to practise. Code decides every pass or fail, and when the model's proposal is unusable, code builds the rounds itself. The only free agent step is recovering a lost lesson, and I am there when it runs.

**The reviewer is not an agent,** even though it runs as a separate subagent. It has no tools and gives one answer. It is a model acting as a judge inside a workflow, and code grades its answers.

**The principle:** a model where judgment is needed, code wherever a check is possible, and a human where a wrong call is expensive. Grading runs as plain code in the page, so the same answer always gets the same verdict, and an answer costs nothing. One exception came with the teacher. A `say` answer (a thought from the native language, said in the new one) that matches none of the answers written in advance waits as "Not sure yet", and the agent judges it in the next run (`spec/09-teacher.md`).

---

## 3. Gates

A gate is only useful if it can fail. Each of these can stop a task, send it back or refuse to grade. The one exception in my build is noted in its row.

| Gate | Where | What it catches |
|---|---|---|
| **Card check** | after lesson analysis | malformed cards are logged, not saved |
| **Grader** | in the page, at answer time | judges without a model; strict only on the words the fix changes; the corrected part alone passes, so does a full sentence; a short form is read both ways ("he's" as *he is* or *he has*) |
| **Grader replay** | after tasks are written | plays every task through the page's own grader with its key and two or three other right answers; refuses a hint that holds a word of the fix; a task that fails never reaches me |
| **Blind reviewer** | after the replay | a model with no tools sees only my screen: no answer, no rule label. It answers as a learner and flags tasks that are unclear, unsolvable or have no error. On its first run it found all seven known broken tasks hidden among 32. In my build it is a step of the run that nothing enforces; in the spec a task needs its "clear" verdict to reach the plan |
| **My report** | "Report this task" on the answer screen | when a reported task is kept, the reviewer gives a second opinion; a disagreement comes to me; every settled case becomes a grader case that the replay runs from then on |
| **Keyboard guard** | in the page | an answer typed in my native alphabet (dictation switched language) is not graded; the page asks me to switch the keyboard |

**The cost of each kind of error.** I decided which mistake of the reviewer is worse: **letting an unfair task through is much worse than a false alarm.** An unfair task hits me directly: I answer correctly and am told I am wrong. A fair task rejected by mistake never reaches me, though it still takes one of my real slips out of practice. So the bar is that the reviewer misses no unfair task on a sample I label myself.

**Where defects are born.** In October I mapped every step for defects that no gate caught, and found seven holes. Five are now closed by the gates above, by reserve days and by git. Two remain in my build. A misquote on a card passes a check that sees form, not content; the spec adds a code check that the quote is in the learner's own lines. And a lost recording has no gate, so I watch it myself.

---

## 4. Incidents and decisions

### Dropping the paid API (8 September)

The first version called a paid model API from code to extract cards from each lesson. Over the summer the project stalled, but six weeks with a fully working API had produced almost no practice, so the API was not the bottleneck. At the same time the recording service moved transcripts behind a paid tier.

**Decision:** no paid API. Extraction moved into Claude Code sessions on my subscription. Code builds the prompt, a Claude session returns the result, and code validates and writes it, so everything after extraction stayed the same. Recording moved to a local open-source app.

**Trade-off:** the daily run needs the Claude app open on my computer. That is why every plan carries reserve days.

### Lessons lost to recorders that wait for a click

Both recorder apps only *notify* when a call starts. Recording begins when I click. In September and October several lessons were never recorded, one was recorded with only one side, and once both apps missed the same lesson.

One miss taught me something about checks. Fifteen minutes before a lesson, a readiness check confirmed the recorder's process, its server and free disk space. The lesson still went unrecorded. The check tested *can it record*, not *will it start recording*.

**What helps:** the second app is a backup, and a recovery step (the one free agent step) reconciles lesson days and rebuilds a missed lesson from it. A verbatim copy works much better than an AI summary of the call: a summary once merged two cases and turned a correct sentence into a "mistake".

**My call:** I watch the recording myself, rather than add a self-starting recorder or a watchdog. The weekly report shows lessons held against lessons recorded, so I will see if that call stops holding.

### A lesson record is not an exam item (24 to 26 October)

**What happened.** The phone page launched on 22 October and served mistakes straight from lesson cards. A card had been designed as a record of a lesson moment, for reading: my raw words, the tutor's correction, a topic. On the phone it became an exam item, and the strict grader required every word of the correction. Half of the "Not yet" verdicts were for correct answers that fixed the slip.

Each field failed in its new role. Raw speech is noisy and full of fragments. A tutor's correction in a live lesson is sometimes a rephrasing or an explanation, not a clean answer key. A topic label is not the context a learner needs to find the slip.

**Why patches failed.** The first reaction was rule-by-rule fixes. One rule grew to six bullet points in a single day. They did not converge, because one field had two jobs: be a faithful record and be a clean answer key.

**Decision.** Split the record from the item. A task is now a separate object with exactly one slip, a key and the accepted parts, written from the card and gated by the replay and the blind reviewer. My call as the learner: the verbatim quote can be sacrificed for one clear slip, and an answer can be just the corrected part.

**Lesson:** when patches do not converge, look for a field with two jobs.

### A grader false negative (fixed 29 October)

The grader had a rule: a word the correction removes must not appear in the answer. Implemented literally, it forbade that word *anywhere* in the answer. An invented example with the same shape:

- Task: *We need to discuss about the budget.*
- Key: *discuss the budget* (the fix removes "about").
- Answer: *Can we discuss the budget you asked about?*
- Verdict: "Not yet", because "about" appears later in the sentence, although the slip is fixed.

**Fix:** the removed word is wrong only where the correction happens. My report became the first grader case. When Claude writes a task, it now adds two or three other right answers (a short form, a polite form, another opening word), and the replay checks them.

**The headline number hid several causes.** On the first day after the gates I reported so many answers that it felt as if a third of the tasks were broken. Resolved one by one, the reports had four causes: slips of my own that the answer screen did not let me see, a task that really was unclear, dictation noise, and this false negative. Only about half were defects of the tasks. A complaint rate mixes causes. Split it before fixing anything.

### A hint that gave the answer away (1 November)

After a "Not yet", the page gave a second try with a reminder line, built from the corrected sentence. My screenshot prompted a count: the line held the answer in 80 of 84 tasks, and on the second try I simply copied it.

**Decision:** the hint is its own field. It names the rule and holds no word of the fix, and the replay refuses a hint that does. One retry after a hint with content is supported by research; a ladder of hints is not.

### Two surfaces, then one (2 November)

I practised on the phone page and on a site on the laptop. The two split the practice and repeated tasks: the same task could come first on both. I moved daily practice to the phone page and removed the laptop homework. The spec goes further and puts every word feature on that one page.

### A moratorium on new parts (2 to 29 November)

On 2 November alone, three new mechanisms went in. Removing never catches up with adding, and Claude's weakness here is that it adds fast and plausibly. So we agreed on a moratorium: until 29 November, no new parts, only fixes, removals and decisions about content. It bound Claude too. I lifted it on 29 November.

### Five days the plan never reached the phone (4 to 9 November)

From 4 November the scheduled task no longer had the tool that wrote the day's set to the store. Each day the set was built, and none reached the phone. The page went through the reserve days of the last plan that did arrive, then kept repeating its last day.

**Decision:** the plan now rides inside the page, and the page is republished every day. A scheduled run could not write a document as large as a day plan to the store, but it can publish the page, and a page with its plan inside also works offline. If publishing fails, the first line of the daily report says so. The weekly report warns when the published plan is stale.

**Lesson:** "built" is not "delivered". The recorder check taught the same thing.

---

## 5. Measurement

**The principle: measure first, change after.** The first monthly check was taken on 29 October, as a baseline.

### What I measure

| Measure | How | Why |
|---|---|---|
| **Monthly check** | for each main place: two of my own slips held back from practice, two new sentences written through the same gates, and four quick "Correct or Wrong?" judgments within six seconds. My build still makes the form by rule; the spec makes it by place | new sentences, same skill; it does not depend on what the tutor happened to correct |
| **Weekly report** | built by code from the week's answers: sittings, mistakes fixed on the first try, the hardest place, places that moved, new words, lessons held and recorded, reports | does practice happen, and are the tasks fair |

The first check already showed how to read it: fixing with time to think comes first, judging fast comes later. So the judgments are where progress shows.

The report's tone is information, not pressure: no streaks, no praise, no guilt. I removed the streak itself, because it rewarded the count, not the practice. Reminders are optional too: most of my sittings started without one, at times I chose.

**The limit of attribution:** places start together and several things change at once, so I can see a trend, but not prove which change caused it.

### Measures I dropped

- **Slips per 1,000 words of my speech, counted from cards.** From September to late October it rose sharply, as if I was getting worse. Most of the rise came from the instrument: cards started being made from verbatim transcripts, so more slips were found; the tutor spent lessons drilling one topic; some lessons had no recording of my side. **Cards measure the tutor and the extraction, not the learner.**
- **The share of deck words that appear in my speech.** I planned it as a main outcome. But a word can be used only when the conversation calls for it, so a share of the whole deck says nothing about how I speak.
- **Time to answer** (9 November). After a miss I often stop to write my own examples of the rule on paper, so the time to an answer says nothing about recall. I removed it everywhere, even from the monthly check, where it had been meant as the main signal. The six-second limit on judgments stays: it is the format of the task, not a measurement.

---

## 6. What came next

On 29 October the order was: safety first, then a written description of the system as it is, then measurement, and only then changes. Most of it was done within days: git and a private repository, a design document for mistakes with a rule that any change to selection, intervals or the grader updates it in the same commit, the monthly check and the weekly report. Then the changes: the grader fix, the keyboard guard, the second opinion on reports, the second try, plans built days ahead, and rule boxes.

### From rule boxes to a teacher

From 30 October practice was scheduled by rule. Each rule sat in a box with a growing gap, and a monthly review screen let rules go and brought new ones in. A month later I had never opened the review, and I saw neither sense nor progress in the boxes. I practised less because of it. I wanted the model, not me, to decide what to practise, and I wanted to see progress.

There was a second lesson. A decision parked on a screen I do not open never gets made: disputed reports and explanations were waiting on one. Now what needs me comes in chat or in the daily report, one question at a time.

On 29 November I approved a new plan: a **teacher** that composes the rounds by places. A model proposes which places to practise and with which tasks. Code checks the proposal, keeps the ledger and a minimum the model can only make stricter, and builds the round alone when the proposal is unusable. Each place moves along a path I can see: Learning, Checking, Known. A place leaves Learning after enough right first answers on new phrases over several days, then needs two checks on new sentences, weeks apart (`spec/09-teacher.md`). For the threshold Claude proposed 7 right of the last 8; I chose 5 of 6.

On 6 December I tried the task types on the phone and kept three: fix a sentence, fill a gap, and say a thought from my native language in the language I am learning. Two went. "Answer about yourself" made me think about my life instead of practising quick recall. "Say it another way" with a given start was too easy: the start nearly held the answer, and a looser start could not be graded fairly by code. Waiting for a model's verdict broke the flow, so every answer gets its verdict at once, from right and wrong answers written in advance; only an answer that matches none of them waits as "Not sure yet". The teacher has composed my daily rounds since 8 December.

In my build the boxes still run in the background as a spare path. The teacher has its own fallback, rounds built by code, so the spec needs one selector, not two: rule boxes and the monthly review are left out (`docs/not-in-the-spec.md`).

### A wiki of places

The teacher needs memory: everything the tutor explained and every slip I made, sorted by what goes wrong. That is the **wiki** (`spec/08-wiki.md`): broad pages with narrow places inside, each place one decision that goes wrong for one reason. A broad label hides what really goes wrong. Inside one topic, one form can be right almost every time while its neighbour is mostly wrong.

On 30 November I changed the plan twice. The wiki became Claude's memory, not something I have to read. And a hundred and sixty tiny pages were too fragmented, so pages became broad, with the narrow places inside them.

The wiki keeps the tutor's words verbatim, and I decide what it says: a wrong rule in it would be practised every day. Conclusions are the exception. The plan was to review the first edits together and let the agent write on its own once enough of them were accepted unchanged. Its conclusions were accepted unchanged in 30 of the first 32 reviewed edits. So conclusions are the agent's to write, with a source, and I can refuse any of them. My build follows the same rule since 14 December.

### What is young

The wiki and the teacher have run only since early December 2026. Their rules may still change, and the spec marks both with an "as of" date. A first check comes at least a week after a place enters Checking, and a second at least a month after that, so no place can reach Known before January 2027. Whether the teacher teaches better than the boxes did, I do not know yet.

### A specification instead of a plugin

On 29 October I decided the public repository should be a kit for anyone who takes lessons with a tutor and has transcripts of them, in any language. My own language and lessons stay private. The first form was a Claude Code plugin. On 2 November I froze that draft: with two live copies of the code, I had to track by memory what to port.

On 14 December I decided to publish a specification instead: what to build, how it behaves, and why. The reader's own agent writes all the code. I turned down a middle option, a spec plus a small setup plugin. An inventory of my build that day showed that the teacher, not the boxes, builds my live practice, and that my design documents had fallen behind the code in places. So v1 covers mistakes and words with the teacher and its wiki, and the spec is written from the code.

The spec is not a copy of my build. It renames things, simplifies where my build has two ways to do one thing, and adds a few things my build does not do yet. The blind review as a hard gate is one of them. I keep a private list of every such difference, so the spec cannot quietly become a system nobody has run. For each new item I decide whether to bring it into my build or to test it on invented lessons in another language.
