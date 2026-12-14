---
learner_name: "<set per learner>"
tutor_name: "<set per learner>"
language: Spanish
native_language: "<set per learner>"
native_script: "<set per learner; empty for a Latin alphabet>"
rules_language: "<set per learner>"
report_language: "<set per learner>"
ui_language: "<set per learner>"
learner_about: "<set per learner: level, and what they use Spanish for>"
practice_goal: "<set per learner at onboarding>"
practice_exclude: []
excluded_fix_words: []
accents: count
ending_rule_in_fix: true
---

# Language profile: Spanish

Written for the acceptance test (`acceptance/`), not yet used by a learner day to day. The
ending rule in `fix` is on, because Spanish endings carry agreement; check it on the grader cases
before trusting it.

## Error types

### `verb_tense`
Role: `slip`. The choice of tense or mood.
- `type_fields`: `{ "tense": "present" | "preterite" | "imperfect" | "present_perfect" | "pluperfect" | "future" | "conditional" | "present_subjunctive" | "imperfect_subjunctive", "trigger": "<what signals it>" }`
- A finished action at a finished time in the imperfect ("ayer iba al mercado" for one trip) is `preterite`. A missing subjunctive after "quiero que", "es importante que" is `present_subjunctive`.

### `ser_estar`
Role: `slip`. ser for identity, origin, time and where an event takes place; estar for states, results and location.
- No `type_fields`.

### `agreement`
Role: `slip`. Gender and number of articles, adjectives and quantifiers; the verb and its subject.
- `type_fields`: `{ "category": "gender" | "number" | "person" }`

### `por_para`
Role: `slip`. por for cause, means, exchange and duration; para for purpose, recipient and deadline.

### `preposition`
Role: `slip`. Other prepositions, including verbs locked to one (pensar en, soñar con, depender de) and the personal a.
- `type_fields`: `{ "options": ["<prep1>", "<prep2>"], "rule": "<when to use which>" }`

### `pronoun`
Role: `slip`. Object and reflexive pronouns: le or lo, se, their place before the verb or attached to it.

### `word_confusion`
Role: `slip`. `agent_noticed: library`. Pairs that are easy to confuse, false friends included (embarazada, actual, realizar).
- `type_fields`: `{ "pair": ["<word1>", "<word2>"], "subtype": "semantic" | "false_friend" | "register", "distinction": "<how to tell them apart>" }`

### `word`
Role: `item`. `tasks: never`: a word goes to the word deck. A single word.
- `type_fields`: `{ "word": "<word with its article for a noun>", "definition": "<plain definition>", "part_of_speech": "noun" | "verb" | "adjective" | "adverb", "example": "<one natural sentence with the word>" }`

### `expression`
Role: `item`. `agent_noticed: library`. An idiom or a fixed phrase (echar de menos, darse cuenta, tener ganas de).
- `type_fields`: `{ "expression": "<the phrase>", "meaning": "<plain definition>" }`

### `pronunciation`
Role: `reference`. Only when the tutor explicitly corrected it.
- `type_fields`: `{ "word": "<word>", "target": "<IPA between slashes, then a short hint>" }`

### Priority in Spanish
Priority 1 includes ser for a state, a wrong tense where the time is clear, and an agreement slip on a common noun.

## Items

Nouns with their article ("el puesto", "la bodega"); verbs in the infinitive; a pronominal verb with "se" ("darse cuenta"). Kinds in the deck: `word` gives `word`, `expression` gives `phrase`. Spanish has no multi-word verb class, so the multi-word share of `NEW_QUOTA` goes to frequent words.

## Standard form

The Diccionario de la lengua española and the Diccionario panhispánico de dudas of the RAE and ASALE decide. Regional variants are standard: vosotros and ustedes, the present perfect or the preterite for today's events, vos where it is used.

## Transcription noise

Speech recognition drops short unstressed words: a, al, de, del, el, la, los, las, que, y, en, se. It may write a word without its accent. A missing short word or accent in a transcript proves nothing.

## Grading

- **Expansions**: none. "al" and "del" are standard contractions; "a el" in an answer is a slip, not a variant.
- **Second reading**: none.
- **Spelling variants**: none.
- **Accents**: `count`. "esta" and "está", "si" and "sí" are different words.
- **Leading words** for word answers: one of el, la, los, las, un, una.
- **Words dropped in `say`**: none.
- **Endings**: o, a, os, as, e, es, s, n, mos.

## Keyboard

Set per learner from `native_script`.

## Fillers

pues, bueno, o sea, este, a ver, como, en plan.

## Notes for task writers

- A blank right after "el", "la", "un" or "una" gives the gender away: avoid it in an agreement task.
- In a `say` task, write out the subject when the thought leaves open who acts, or accept every person.
- Accept both vosotros and ustedes forms where the thought allows both.

## Word frequency

The Zipf frequency of the `wordfreq` package for Spanish; 3.5 and above is frequent.

## Word intake

Above A1 to A2.

## Conversation topics

Set per learner at onboarding.
