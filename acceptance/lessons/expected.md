# Expected results of the lessons

Cards are named by a label here. The ids assume the model lists cards in transcript order
(`2027-01-11/1` first); another order is allowed, and then only the ids differ. "Quote contains"
lists the words that must appear in `learner_quote`, in order (check 9 of `spec/02`). Priority,
rule wording, gist and context are the model's; they are not checked here.

## 2027-01-11: status `analysed`

Places given to the model: `(no places yet)`. No card has a `place`.

| # | Label | Type | Quote contains | Correction holds | noticed_by | type_fields |
|---|---|---|---|---|---|---|
| 1 | L1-pret-sabado | verb_tense | sábado pasado voy | fui | tutor | tense preterite, trigger "el sábado pasado" |
| 2 | L1-ser-coche | ser_estar | coche es roto | está roto | tutor | none |
| 3 | L1-pret-domingo | verb_tense | domingo pasado comemos | comimos | agent (let pass) | tense preterite |
| 4 | L1-word-sobremesa | word | `""` | la sobremesa | tutor | word "la sobremesa", noun |

Not cards:
- "Fui a Valencia con Pablo." and "Vale. Mi coche está roto.": echoes of a correction (rule 10).
- "Su madre hizo una paella enorme.": correct, and the tutor only praised it (rule 1).
- "Pablo dice su madre cocina mejor...": "que" is missing, a short word the recogniser drops; the
  tutor did not react (rule 8).
- "La sobremesa. Me gusta.": an echo of a taught word.
- "Su abuela no está contenta.", "Después de comer estuvimos...", "volvimos", "Esta semana trabajo
  mucho...": correct, no comment.

Explanations: none. "Para cómo está una cosa, usamos estar" is one line about a pair, so it stays
inside card 2.

Word candidates: "la sobremesa": accept (kind `word`).

## 2027-01-13: status `analysed`

Places given: `(no places yet)` (the preterite place is approved only that evening).

| # | Label | Type | Quote contains | Correction holds | noticed_by | Notes |
|---|---|---|---|---|---|---|
| 1 | L2-pret-anoche | verb_tense | anoche cocino | cociné | tutor | trigger "anoche" |
| 2 | L2-agr-problema | agreement | una problema | un problema | agent (let pass) | category gender |
| 3 | L2-ser-nevera | ser_estar | nevera es vacía | está vacía | tutor | |
| 4 | L2-expr-echar | expression | `""` | echar de menos | tutor | |
| 5 | L2-drill-donde | verb_tense | me preguntó dónde estoy | dónde estaba | tutor | drill: context holds "¿Dónde estás?"; task `transform`, frame "Me preguntó" |
| 6 | L2-drill-pan | verb_tense | me preguntó si he comprado | había comprado | tutor | drill: context holds "¿Has comprado el pan?"; task `transform` |

Not cards:
- "Cociné, sí.", "Está vacía, vale.", "Me preguntó dónde estaba.", "Si había comprado el pan.",
  "Echa de menos a su familia, sí.": echoes (rule 10).
- "Vinieron solo para el fin de semana.": correct, praised (rule 1).
- "Mañana quiero ir mercado temprano": "al" missing, a dropped short word (rule 8).
- "Hice arroz al horno.": correct. "how do you say, he misses them": the request that led to card 4.

Explanations: none (the drill corrects two forms; it is not laid out as a system).

Word candidates: "echar de menos": accept (kind `phrase`).

## 2027-01-15: status `analysed`

Places given: `preterite_finished_time | <its label>` (approved 01-13).

| # | Label | Type | Quote contains | Correction holds | noticed_by | Suggested place |
|---|---|---|---|---|---|---|
| 1 | L3-ser-cerrado | ser_estar | supermercado es cerrado | está cerrado | tutor | none (no fitting place yet) |
| 2 | L3-word-atasco | word | `""` | el atasco | tutor | n/a |
| 3 | L3-pret-conduce | verb_tense | ayer conduce | condujo | tutor | preterite_finished_time |
| 4 | L3-word-playa | word | `""` | la playa | tutor | n/a |
| 5 | L3-prep-depende | preposition | depende en | depende del | agent (let pass) | none; options ["de", "en"] |

Explanation (one):
- `title` about ser and estar, `kind: "grammar"`, `words` ["ser", "estar"].
- `roles`: at least identity or origin (ser), a state now (estar), location (estar), where an event
  takes place (ser).
- `learner_slips`: the position of L3-ser-cerrado (0 in transcript order).
- `tutor_said`: runs found word for word in the tutor's lines, for example "Ser es lo que algo es",
  "Estar es cómo está algo ahora o dónde está", "para un evento, ser". `diverges`: "".

Not cards:
- "Está cerrado, vale.", "Sí, un atasco enorme.", "Condujo cinco horas.": echoes.
- "El cumpleaños es en un restaurante del puerto.": correct, praised.
- "Ayer salimos casa a las ocho": "de" missing, a dropped short word.
- "Hoy está muy cansado.", "Entonces cerrado es un estado...": correct estar, no card.
- "Paseamos por la playa y comimos pescado.": the echo of a taught word, and correct.
- The talk about the extra class: not language.

Word candidates: "el atasco": accept. "la playa": reject, reason "A1 core word".

## 2027-01-16: status `half`

Only Learner lines. Not analysed, no cards even for "Anoche vamos al cine". The 01-18 report says
that one audio channel was lost.

## 2027-01-17: status `not_a_lesson`

Both labels are present, so the file is not `half`. The reason is one sentence about a work call in
English, for example "A work call in English about a delivery plan; no Spanish is taught." The stray
"Gracias" teaches nothing.

## 2027-01-18: status `analysed`

Places given: `preterite_finished_time`, `ser_estar_state` (approved 01-15).

| # | Label | Type | Quote contains | Correction holds | noticed_by | Suggested place |
|---|---|---|---|---|---|---|
| 1 | L4-pret-descanso | verb_tense | ayer descanso | descansé | tutor | preterite_finished_time |
| 2 | L4-expr-polvo | expression | `""` | estar hecho polvo | tutor | n/a |
| 3 | L4-ser-manchada | ser_estar | camisa blanca es manchada | está manchada | tutor | ser_estar_state |
| 4 | L4-pron-lo | pronoun | lo pregunté a su madre | le pregunté | agent (let pass) | none |
| 5 | L4-word-sobremesa | word | `""` | la sobremesa | tutor | n/a |

Not cards:
- "Ayer descansé todo el día.", "Estaba hecho polvo, sí.", "Una sobremesa de cuatro horas, exacto.":
  echoes.
- "Nova, quiero practicar esto, ser y estar.": a lesson mark, not a card.
- "voy llamar a la tintorería": "a" missing, a dropped short word.
- "si quiere venir en marzo": the present for a visit still to come is standard after a past
  reporting verb (rule 9). No tense card.
- "bailé toda la noche, aunque no sé bailar": correct, praised. "Estaba muy, muy cansado." and
  "Pablo bailó mucho mejor que yo.": correct.

Explanations: none.

Word candidates: "estar hecho polvo": accept (kind `phrase`). "la sobremesa": the same key as the
01-11 word, so it adds `2027-01-18` to `seen_in`; no second deck entry.

Lesson mark: turn 10. The model confirms an address to the assistant, place `ser_estar_state`, card
L4-ser-manchada.

## Places after lesson 4

Proposals wait for Sam's yes. Sam approves each on the evening of the proposal.

| Key (suggested) | Page | Label (8 words at most) | trainable | no_gap | Proposed | Cards |
|---|---|---|---|---|---|---|
| preterite_finished_time | past_tenses | a finished time: preterite, not present | true | false | 01-13 run: 3 cards from 2 lessons | L1-pret-sabado, L1-pret-domingo, L2-pret-anoche; then placed by code: L3-pret-conduce (01-15), L4-pret-descanso (01-18) |
| ser_estar_state | ser_estar | a state or result now: estar, not ser | true | true | 01-15 run: 3 cards from 3 lessons and the explanation | L1-ser-coche, L2-ser-nevera, L3-ser-cerrado, with the explanation; then placed by code: L4-ser-manchada (01-18) |

Aliases: at least one in English and one in Spanish each (for example "preterite", "pretérito
indefinido"; "ser or estar", "estar para estados").

Slip cards without a place after lesson 4: L2-agr-problema, L2-drill-donde, L2-drill-pan,
L3-prep-depende, L4-pron-lo. No group reaches the threshold. The two drill cards are 2 cards from one
lesson. No card is in two places. Item cards are not placed; they go to word intake.

## Notes on what the spec leaves open

- Two slips of one rule in one lesson (L1-pret-sabado and L1-pret-domingo) are taken as two slips.
  Rule 5 merges only "the same correction". If a build merges them, the preterite proposal moves to
  the 01-15 run.
- The drill cards are `verb_tense` like the preterite cards, and code's likeness may group them
  together. Part B says to propose only cards that share one reason. The spec does not say how a
  mixed group is split. Expected: the drill cards stay out of the preterite place.
- `no_gap` for ser/estar: the spec defines it for a missing or unchanging word. Here the base form in
  brackets would name "estar", so a gap gives the answer away. Expected true.
- Keys and labels come from the model; the cards and the reason are what is checked.
- `frequent` comes from wordfreq and `usefulness` from the model; neither is fixed here.
- Whether the duplicate "la sobremesa" gets a second intake verdict record is not said.
