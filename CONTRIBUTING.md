# Contributing to Get Fluent

This repository is a specification: it describes Get Fluent so that an agent can build it. It holds
no code and no learner data.

- **Keep the core language-neutral.** Anything that depends on the language goes into a profile in
  `profiles/`, with grader cases in `grader-cases/`.
- **Keep numbers in `parameters.md`.** The text of the spec names a parameter; it does not repeat
  its value.
- **Keep every "Ready when" true.** A change to a rule changes its "Ready when" and, where it shows,
  the cases in `grader-cases/` and the expectations in `acceptance/`.
- **Say why.** A rule without its reason gets changed back by the next reader. Add the reason in
  the file's "Why it works this way", and a line in `docs/decisions.md` for a decision that shapes
  the design.
- **Use invented examples only.** Never real lesson text, real names or other personal data.
- **Turn on the privacy guard** before your first commit: run `git config core.hooksPath .githooks`,
  then list your private patterns in `.git/info/private-patterns`, one extended regular expression
  per line. The guard refuses every commit while that list is missing, and the list itself never
  leaves your machine.
- **List every change in `CHANGELOG.md`.**
- **In texts for people,** use periods, commas and colons instead of em dashes.
