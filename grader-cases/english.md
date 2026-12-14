# Grader cases: English

Every case must keep its verdict whenever the grader changes (`spec/05-grader.md`). All cases are
invented. A learner's own settled disputes are added below the line at the end, in the same form,
in the learner's own folder, never in this repository.

## fix: a word the fix replaces

`said` "She have two cats." · `accept` ["She has two cats."]

| Answer | Verdict | What it shows |
|---|---|---|
| She has two cats. | perfect | the whole sentence |
| has | perfect | the corrected part alone |
| She's two cats. | perfect | the second reading: 's as has |
| She hass two cats. | not_yet | a typo in the word the fix adds |
| She has got two cats. | almost | an extra word outside the fix |
| She have got two cats. | not_yet | the slip is still there |
| She has two cat. | perfect | outside the fix, a near word is forgiven (the ending rule is off for English) |

## fix: a word the fix removes

`said` "I am agree with you." · `accept` ["I agree with you."]

| Answer | Verdict | What it shows |
|---|---|---|
| I agree with you. | perfect | the whole sentence |
| I agree | perfect | a stretch that covers both neighbours of the removed word |
| agree | almost | one neighbour alone does not cover the fix |
| I'm agree with you. | not_yet | the removed word, after expansion, at its old place |
| I agree with you completely. | perfect | a word after the sentence is dropped |

## transform

`said` "Where is the station?" · `frame` "Could you tell me" · `accept` ["where the station is"]

| Answer | Verdict | What it shows |
|---|---|---|
| where the station is | perfect | the rest after the frame |
| Could you tell me where the station is? | perfect | the frame typed in front is dropped |
| where is the station | not_yet | word order is the slip |
| Could you tell me where is the station? | not_yet | the same, with the frame |

## gap

`said` "I _____ (see) that film twice." · `accept` ["have seen"]

| Answer | Verdict | What it shows |
|---|---|---|
| have seen | perfect | the blank |
| 've seen | perfect | an expansion |
| I've seen that film twice. | perfect | the whole sentence, with an expansion |
| seen | not_yet | the answer must cover the whole blank |
| saw | not_yet | the wrong form |
| have saw | not_yet | no typo or near form is forgiven in a gap |

## say

`accept` ["I went to the cinema yesterday.", "Yesterday I went to the cinema."] · own place
`perfect_with_finished_time` · `wrong`:

- "I have gone to the cinema yesterday." · `perfect_with_finished_time` · "a finished time: past simple"
- "I went in the cinema yesterday." · `to_for_movement` · "movement towards a place takes to"

| Answer | Verdict | What it shows |
|---|---|---|
| I went to the cinema yesterday | perfect | a right way |
| Yesterday I went to the cinema | perfect | the other right way |
| I went to cinema yesterday | perfect | articles are dropped in `say` |
| I went to the cinema yesterdy | perfect | a typo |
| I have gone to the cinema yesterday | not_yet | the own place's wrong way, with its why |
| I went in the cinema yesterday | almost | another place's wrong way, with its why |
| I went to the cinema last night | not_sure | right, but not a listed right way |
| I go to the cinema yesterday | not_sure | wrong, but not a listed wrong way |

## words

Accepted form "to cope with".

| Answer | Verdict | What it shows |
|---|---|---|
| cope with | perfect | the leading "to" is dropped |
| to cope with | perfect | the form itself |
| I can cope with it | perfect | the answer contains the form |
| cope wth | almost | similarity 0.94: close, not right |
| cope | not_yet | similarity 0.62 |

---

_Settled disputes of the learner go here, in the learner's own copy._
