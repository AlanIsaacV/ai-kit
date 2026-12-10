# Interview answers nobody can give or anchor

Read by `bootstrap` at step 3 when the person in the room does not know this
repository, and at step 4 when an answer to question 2 cannot be anchored.

## "I don't know" is a complete answer — step 3

**When the person in the room does not know this repository** — they inherited it,
they are bootstrapping somebody else's checkout — questions 2 and 3 have no honest
answer, and pressing produces invented constraints, which is the worst possible
content for a `CLAUDE.md`. Take "I don't know" as a complete answer and record the
probe rather than filling it:

```bash
memory add --dir <target-repo> --plan repo-bootstrap --kind open-question \
  --title "Where does this repository's code mislead a reader who only reads it? — unanswered at bootstrap" \
  --body "Asked during bootstrap; nobody in the conversation had worked in this repository.
The CLAUDE.md points at the gotcha log, which is empty on this surface for that reason and not because the code holds no traps." \
  --about <area>
```

Then the `CLAUDE.md` carries the commands and the pointer and no invariants, and
it says that the traps have not been collected yet. An empty section that says why
it is empty is worth having; a filled one that somebody guessed is not.

## An answer you cannot anchor — step 4

**An answer you cannot anchor is not written as a `gotcha`.** Two honest homes for
it: if it is about specific code whose location nobody can pin right now, it is an
`open-question` carrying what was said; if it is a repository-wide rule rather
than a claim about lines — "never hand-edit the generated client" — it was an
answer to question 3 and it belongs in the `CLAUDE.md`'s rules, not in the log.
What must not happen is an anchor drawn at a plausible-looking file to satisfy the
flag.
