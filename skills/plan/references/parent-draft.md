# A parent objective's draft

Read by `plan` at step 5 when the objective is not executable, before its draft
is written.

```markdown
# Objective: <one line>

## Request
<Root objective only; a child leaves this section out. What the user said, verbatim
and in their language, quoted rather than restated.>

## What I understood
<The problem in your words, with enough detail that a wrong reading is
obvious to the user. Not a restatement of their sentence.>

## Findings
- <one line per claim `explore` established, followed by its `path:line` anchors.
  Keep the anchors — they are what lets a child revalidate this claim mechanically
  instead of exploring it again from scratch.>

## Objective
<What must be true when this is done. One paragraph.>

## Premise
<What has to be true for this tree to be worth doing, in one line, stated so it
could be false. Then `Falsified by:` the cheapest observation that would show it
is not, and what it returned if you ran it here. A parent declares this once and
its children inherit it.>

## Landing condition
<One of `worktree` | `committed` | `merged` | `deployed` | `user-saw-it`, and who
does it. A parent declares this once for everything underneath it. Above
`worktree`, one line follows per check a child needs the deployed system for,
added when that child is written.>

## How this serves the objective above
<One line. A root objective serves the request that opened it.>

## Assumptions I made
- <each judgment call you made without asking, one line: what you decided, the
  alternative it displaced, and `provenance:` one of `you chose this`,
  `their words`, `my call`>

## What I don't know
- <each open question, including gaps `explore` reported>

## Constraints
- <technical, product, or process limits that bind the work>

## Out of scope
- <what this objective explicitly does not cover>

## Success criteria
- <observable statements. Each one must be able to fail.>

## Orientation
<Areas likely involved, known risks, a tentative order of attack, and the
children this objective probably has — one sentence each, as prose. This is a
sketch to steer by, not a contract. Say so in one line.>

## Sources
- <what you read or resolved; library versions with where you checked>
```
