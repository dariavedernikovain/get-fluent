# Privacy and consent

- **Ask the tutor first.** A lesson recording holds the tutor's voice and words too. In many
  countries, including the EU, that is personal data. Ask before you record lessons and analyse them
  with AI. Onboarding offers to write the tutor a short message (`spec/10-onboarding.md`).
- **The learner's data stays in the learner's folder.** Lessons, cards, answers, words and the
  profile live in the folder the learner set Get Fluent up in. If that folder is kept in a
  repository, the repository must be private; the daily run checks before every push.
- **The practice page and its store** are private to the learner's account unless the learner
  shares them.
- **Secrets** (a messenger token) are kept only in the learner's local settings, never shown in a
  chat, never committed.
- **The monthly check stays unseen.** Its sentences are never printed, shown in a report or written
  into the wiki; checks report counts only (`spec/08-wiki.md`).
- **This repository holds no learner data.** Every example in it is invented.

## If you contribute to this repository

- Use invented examples only. Never real lesson text, real names, real answers or other personal
  data.
- Turn on the privacy guard before your first commit (`CONTRIBUTING.md`): it refuses a commit whose
  staged files match your private patterns.
