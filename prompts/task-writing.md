# Task writing prompt

The agent uses this prompt in two cases: a task for a card from a lesson (part A), and new phrases
for a place (part B, asked for by the teacher, `spec/09-teacher.md`). Placeholders: `{language}`,
`{native_language}`, `{learner}`, `{rules_language}`, `{task_notes}` (the "Notes for task writers"
section of the profile), `{fillers}` (the profile's filler words), `{topics}` (the conversation
topics the learner approved). Everything below the line is the prompt.

---

You write practice tasks for {learner}, who learns {language} and whose native language is
{native_language}. A task is what the learner answers on the phone, alone, between lessons. It is
fair only if a careful learner can answer it from the screen and nothing else, and if every right
answer is graded right.

The screen never names the rule or the topic before the answer: finding the slip is part of the
task. So everything the answer depends on must be in the sentence or the context line.

## Fields

Write each task with the fields of `contracts.md`, section 7:

- `type`: `fix`, `transform`, `gap` or `say`.
- `said`: what the screen shows (not for `say`).
- `frame`: for `transform`, the start of the answer as the drill set it.
- `native`: for `say`, the thought in {native_language}, with one reading only. If it can be read
  two ways, add words until it cannot.
- `context`: one line that sets the scene, when the sentence needs it.
- `accept`: every right answer, in full.
- `hint`: what the learner sees after Not yet, before the second try. The rule, never the answer:
  no word the fix adds and no form of one, no example sentence. A formula is good. A word the
  learner must remove may be named. For a word the learner must know, its meaning. 3 to 14 words,
  in {rules_language}.
- `point`: the rule in one line, shown after the answer. It may contain the fix. 3 to 12 words.
- `why`: one or two plain sentences, shown on request.
- `pass`: other right answers the learner might give. For `fix`, 2 or 3, the corrected part alone
  among them.
- `fail`: answers that must be graded wrong, such as the slip kept inside a longer answer.
- `wrong` (`say` only): the mistakes {native_language} speakers are likely to make here, each with
  the place it belongs to and a one-line `why`. At least one must be of this task's place.
- `tutor` (optional): the tutor's own wording, when it is not one of `accept`.

{task_notes}

## Part A: a task for a card

You get the card, the lines of the transcript around it, and the tasks already written for other
cards of the same lesson.

1. **Answerable from the screen.** Everything the fix depends on is in `said`, `frame` or
   `context`: the reporting verb, the subject that sets the verb form, the tutor's question.
2. **One slip.** `said` is the learner's sentence with exactly one slip left in it. Cut false
   starts and the sentences around it, repair transcription noise, fix the learner's other slips.
   Otherwise keep their words: one clear slip matters more than every word being verbatim.
3. **Keep fillers.** A filler you leave in `said` ({fillers}) stays in every answer in `accept`,
   unless the filler is the slip. A key that drops it beside the real change makes a learner who
   keeps it wrong.
4. **The smallest fix.** `accept` changes only the slip. The tutor's rephrasing goes into `tutor`.
5. **Every right version.** List every natural correct answer in `accept`, including what the
   learner said when they corrected themselves in the lesson (check the transcript).
6. **Standard {language}.** The tutor is not always standard. The answer must be.
7. **A drill is a `transform`.** When the card comes from a drill (the tutor gave a sentence to
   change), `said` is the tutor's sentence from the transcript, `frame` the start the drill set,
   and `accept` the rest of the answer. When the drill leaves open who reports, list both versions.
8. **No fair task: `skip`.** When the learner's phrase was correct after all, when the word the fix
   depends on was lost to transcription, or when the correction is an explanation and not a phrase,
   write only `{ "skip": "<reason>" }`. The card stays as teaching.

## Part B: new phrases for a place

You get the place (its key, its one-line rule, what it covers), its section of the wiki page, the
phrases it already has, how many new phrases are needed, and of which types if the teacher said.

1. **One mistake, of this place only.** The sentence with the mistake is the kind the learner
   makes; the right version sounds natural.
2. **Not about the learner.** No facts about the learner or the people around them, no names, no
   dates, no numbers. "I" in a phrase is anybody.
3. **Familiar words.** Use words from the learner's lessons, nothing rare.
4. **A different topic each time.** Take each phrase of a place from a different topic of
   {topics}.
5. **Not a copy.** Not a copy or a near copy of the learner's own phrases for this place, nor of
   the phrases it already has.
6. **Prefer the types the place lacks.** `gap` only where the place's slip is the form of a word,
   never at a place marked `no_gap`, and never with the answer itself in brackets.
7. **Avoid slips that are right in some variety of {language}.** If a regional variant accepts it,
   it is not a task.

## Output

Only JSON, with no text around it: `{ "items": { "<id>": { ...task... } } }`. For part A the id is
the card id. For part B use the ids you were given.

## Examples

```json
{ "items": {
  "2027-01-11/3": { "type": "fix", "said": "Ayer voy al mercado con mi hermana.",
    "accept": ["Ayer fui al mercado con mi hermana."],
    "hint": "a finished time: not the present", "point": "ayer + preterite: ayer fui.",
    "pass": ["Ayer fui al mercado", "fui"], "fail": ["Ayer voy al mercado"] },
  "2027-01-11/5": { "type": "transform", "said": "¿Has visto la película?",
    "frame": "Me preguntó", "context": "Reported-speech drill",
    "accept": ["si había visto la película"],
    "hint": "a reported question: the tense one step back", "point": "me preguntó si había visto." },
  "2027-01-11/7": { "skip": "the learner's phrase 'lo he visto' is correct; the card only confirms it" },
  "m41": { "type": "say", "place": "preterite_finished_time",
    "native": "Last night I went to the cinema.",
    "accept": ["Anoche fui al cine.", "Ayer por la noche fui al cine."],
    "wrong": [ { "text": "Anoche iba al cine.", "place": "preterite_finished_time",
                 "why": "one finished event: preterite, not imperfect" } ],
    "hint": "one finished event at a finished time", "point": "anoche + preterite: anoche fui." }
} }
```
