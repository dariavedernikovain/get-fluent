# Grader cases: Spanish

For the profile in `profiles/spanish.md`: no expansions, accents count, the ending rule on in
`fix`. All cases are invented. A learner's own settled disputes are added below the line at the
end, in the learner's own folder, never in this repository.

## fix: a word the fix replaces

`said` "Ayer voy al mercado con mi hermana." · `accept` ["Ayer fui al mercado con mi hermana."]

| Answer | Verdict | What it shows |
|---|---|---|
| Ayer fui al mercado con mi hermana. | perfect | the whole sentence |
| fui | perfect | the corrected part alone |
| ayer fui al mercado | perfect | a stretch that covers the fix |
| Sí, ayer fui al mercado con mi hermana. | perfect | a word before the sentence is dropped |
| Ayer fui al mercado con mi hremana. | perfect | a typo outside the fix |
| ayer fui al mercdo | almost | a partial answer must be exact |
| Ayer fui al mercado con mi madre. | almost | another word outside the fix |
| Ayer fui al mercado con mi hermano. | almost | another ending outside the fix (the ending rule) |
| Ayer fue al mercado con mi hermana. | not_yet | the word the fix adds is wrong |
| Ayer voy al mercado con mi hermana. | not_yet | the slip is still there |

## fix: accents

`said` "Mi hermana es cansada hoy." · `accept` ["Mi hermana está cansada hoy."]

| Answer | Verdict | What it shows |
|---|---|---|
| está | perfect | the corrected part alone |
| Mi hermana está cansada | perfect | a stretch that covers the fix |
| Mi hermana esta cansada hoy | not_yet | the accent of the word the fix adds counts |
| Hoy mi hermana está cansada | almost | a correct reordering |
| mi hermana está muy cansada hoy | almost | an extra word outside the fix |
| Mi hermana está cansado hoy | almost | another ending outside the fix (the ending rule) |

## gap

`said` "Anoche _____ (ir) al cine." · `accept` ["fui"]

| Answer | Verdict | What it shows |
|---|---|---|
| fui | perfect | the blank |
| fui al cine | perfect | a stretch that covers the blank |
| Anoche fui al cine | perfect | the whole sentence |
| fuí | not_yet | a gap forgives no typo, accents included |
| iba | not_yet | the wrong form |

## say

`accept` ["Ayer estuve en casa."] · own place `preterite_finished_time` · `wrong`:

- "Ayer estaba en casa." · `preterite_finished_time` · "a finished time: preterite"
- "Ayer estuve en la casa." · `home_no_article` · "en casa takes no article"

| Answer | Verdict | What it shows |
|---|---|---|
| Ayer estuve en casa | perfect | the right way |
| Ayer estaba en casa | not_yet | the own place's wrong way, with its why |
| Ayer estuve en la casa | almost | another place's wrong way, with its why |
| Ayer yo estuve en casa | not_sure | right, but not a listed right way |
| Ayer estuve en mi casa | not_sure | not a listed way |

## words

Accepted form "el puesto".

| Answer | Verdict | What it shows |
|---|---|---|
| puesto | perfect | the leading article is dropped |
| un puesto | perfect | the leading article is dropped |
| el puesto. | perfect | punctuation is ignored |
| pueston | almost | similarity 0.92: close, not right |
| puerto | almost | similarity 0.83 |
| tienda | not_yet | another word |

---

_Settled disputes of the learner go here, in the learner's own copy._
