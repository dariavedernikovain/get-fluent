---
learner_name: "<set per learner>"
tutor_name: "<set per learner>"
language: English
native_language: "<set per learner>"
native_script: "<set per learner: the Unicode range of the native language's letters, e.g. U+0370-U+03FF for Greek; empty for a Latin alphabet>"
rules_language: English
report_language: "<set per learner>"
ui_language: English
learner_about: "<set per learner: level, and what they use English for>"
practice_goal: "<set per learner at onboarding>"
practice_exclude: []
excluded_fix_words: []
accents: count
ending_rule_in_fix: false
---

# Language profile: English

The profile in daily use in the author's build, with the learner's own fields left to set. A
profile for another language can start from a copy of this file.

## Error types

### `grammar_mistake`
Role: `slip`. A grammatical error that no more specific type covers.
- `type_fields`: `{ "category": "agreement" | "missing_auxiliary" | "questions_negation" | "verb_forms" | "verb_patterns" | "comparison" | "word_order" | "tense_or_aspect" }`. Exactly one; there is no "other".
  - `agreement`: subject and verb (she have → she has; the people who works → work)
  - `missing_auxiliary`: a dropped am, is, are or have (I going to → I am going to)
  - `questions_negation`: do-support in questions and negatives (Is it costs much? → Does it cost much?)
  - `verb_forms`: irregular verbs, participles, the passive (I have went → I have gone)
  - `verb_patterns`: gerund or infinitive, purpose (I enjoy to swim → I enjoy swimming)
  - `comparison`: comparatives, so and such, as...as (more cheap → cheaper)
  - `word_order`: embedded questions, adverb position (I don't know where is the station → where the station is)
  - `tense_or_aspect`: a tense choice inside another structure. When the teaching moment is the tense rule itself, use `tense_rule`.

### `tense_rule`
Role: `slip`. When to use which tense.
- `type_fields`: `{ "tense": "<label>", "trigger": "<what signals this tense>" }`
- `tense` is exactly one of: `present_perfect`, `present_perfect_continuous`, `simple_past`, `past_continuous`, `past_perfect`, `simple_present`, `present_continuous`, `present_continuous_for_future`, `will_future`, `second_conditional`, `third_conditional`. Any other spelling lands in a group of its own.
- A present perfect used with a finished time ("I have met him last week") is `present_perfect`. A tense wrongly used after "if" in a real condition ("if I will have time") is `simple_present`.

### `modal_verb`
Role: `slip`. can, could, should, may, might, must.
- `type_fields`: `{ "modal": "<modal>", "function": "ability" | "permission" | "request" | "possibility" | "advice" | "obligation" }`

### `preposition_pair`
Role: `slip`. Prepositions that are easy to swap (in, on or at for places and times; ask about or ask for). Also the home for **prepositional verbs**: a verb locked to one preposition while keeping its plain meaning (depend on, listen to, cope with). These are not phrasal verbs.
- `type_fields`: `{ "options": ["<prep1>", "<prep2>"], "rule_a": "<when to use the first>", "rule_b": "<when to use the second>" }`
- For a verb with only one valid preposition: the correct one first, the most likely wrong swap (or `"none"`) second, and `rule_b` says no other preposition works.

### `verb_collocation`
Role: `item`. Verbs that look interchangeable but are not: make or do, take or have, say or tell.
- `type_fields`: `{ "verb_pair": ["<verb1>", "<verb2>"], "rule": "<when to use which>" }`

### `phrasal_verb`
Role: `item`. A verb with a particle (up, out, off, in, away, back, down, over), sometimes plus a preposition, where the combination **changes the verb's meaning** into something the words alone do not predict: turn into (= become), come up with (= invent), put up with (= tolerate). The test is semantic.
- `type_fields`: `{ "phrasal": "<verb + particle>", "meaning": "<plain definition>", "register": "casual" | "neutral" | "formal" }`
- Not a phrasal verb: a verb with a fixed preposition whose meaning does not change (depend on) → `preposition_pair`; an idiom built on a prepositional phrase (keep in touch) → `fixed_expression`; a complement pattern (spend time + -ing) → `grammar_mistake` with `verb_patterns`.

### `fixed_expression`
Role: `item`. `agent_noticed: library`. Idioms with a locked structure: in no time, out of the blue, on the same page.
- `type_fields`: `{ "expression": "<the phrase>", "meaning": "<plain definition>", "register": "casual" | "neutral" | "formal" }`

### `vocabulary`
Role: `item`. `tasks: never`: a word goes to the word deck. A single word that stands alone. If it belongs to a fixed expression or a collocation, use those types.
- `type_fields`: `{ "word": "<word>", "definition": "<plain definition>", "part_of_speech": "noun" | "verb" | "adjective" | "adverb", "example": "<one natural sentence with the word, built on how it came up in this lesson>" }`
- `example` reads as usage, not as a definition.

### `word_confusion`
Role: `slip`. `agent_noticed: library`. Pairs that are easy to confuse.
- `type_fields`: `{ "pair": ["<word1>", "<word2>"], "subtype": "semantic" | "auditory" | "register" | "false_friend", "distinction": "<how to tell them apart>" }`
- Examples: sensible and sensitive (semantic), live and leave (auditory), kids and children (register), actual and current (a false friend for speakers of many European languages).

### `pronunciation`
Role: `reference`. Only when the tutor explicitly corrected it.
- `type_fields`: `{ "word": "<word>", "issue": "vowel" | "stress" | "consonant" | "syllable_count" | "other", "target": "<IPA between slashes, then a short hint>" }`

### `conversation_pattern`
Role: `reference`. Language for managing a conversation: greeting, interrupting politely, clarifying, asking.
- `type_fields`: `{ "function": "greeting" | "interrupting" | "clarifying" | "polite_request" | "thanking" | "other", "alternatives": ["<phrase1>", "<phrase2>"] }`

### `article_usage`
Role: `slip`. a, an, the or no article.
- `type_fields`: `{ "article": "a" | "an" | "the" | "zero", "rule": "<when to use it in this context>" }`

### Priority in English
Priority 1 includes a missing auxiliary verb, the wrong tense where the context is clear, and a missing article in a basic position.

## Items

Verbs in the deck with "to" ("to borrow"); nouns without an article. Kinds in the deck: `vocabulary` gives `word`; `fixed_expression` and `verb_collocation` give `phrase`; `phrasal_verb` gives `multiword_verb`, by the semantic test above.

## Standard form

The current Cambridge, Oxford and Merriam-Webster dictionaries and usage guides decide. British and American variants are both standard ("I didn't decide yet" is fine in American English, so it is no present perfect slip). A register choice is not an error.

## Transcription noise

Speech recognition drops contractions and short unstressed words: 'm, 's, 're, 've, 'd, is, are, am, a, an, the, to. It does so the same way every time the learner speaks fast, so a repeated "missing" word proves nothing. It also mangles names and turns the tutor's words in other languages into nonsense.

## Grading

- **Expansions**, in this order: won't → will not; can't and cannot → can not; n't → not. Without the apostrophe (phones drop it): dont, doesnt, didnt, isnt, arent, wasnt, werent, hasnt, havent, hadnt, couldnt, shouldnt, wouldnt, mustnt → "... not"; im → i am; ive → i have; thats, whats → "... is"; youre, theyre → "... are". With the apostrophe: 'm → am, 're → are, 's → is, 've → have, 'll → will, 'd → would.
- **Second reading**: 's as has, and "that's", "what's" as "that has", "what has"; 'd as had. A key that means has or had is written in full.
- **Spelling variants**, for words of six letters or more: a doubled l before an ending (travelled, traveled); -our and -or; -ise and -ize (with -ised, -ising, -isation); -yse and -yze; -tre and -ter; -ence and -ense (defence, defense); -ogue and -og.
- **Accents**: not applicable.
- **Leading words** for word answers: one of to, a, an, the.
- **Words dropped in `say`**: a, an, the.
- **Endings**: s, es, ed, d, ing.

## Keyboard

Set per learner from `native_script`. The page says: "Letters of your keyboard's other language. Switch the keyboard to English and try again."

## Fillers

somehow, actually, basically, really, just, kind of, sort of, you know, I mean, a bit, a little, like.

## Notes for task writers

- Write a key that means has or had in full.
- Never put "a" or "an" right before a blank: it gives the answer away.
- In a reported-speech drill where the report could come from either person, accept both pronoun versions ("if I was ready", "if you were ready").

## Word frequency

The Zipf frequency of the `wordfreq` package for English; 3.5 and above is frequent.

## Word intake

Above A1 to A2. Not an everyday compound noun of the most basic kind ("bus stop").

## Conversation topics

Set per learner at onboarding.
