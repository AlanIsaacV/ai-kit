# The ancestor that lands

Read by `inbox` at step 3: the first part when the objective being closed is a
parent waiting on its landing, the second after a batch that wrote `met`,
`cancelled` or `separated` on an objective with a `parent` — at step 3 or at
step 4.

## Closing a parent's landing

The same lines close a parent's landing, with the parent's id as `<objective-id>`
and, as `<owed-id>`, the `owed` record the walk to the ancestor that lands wrote
on it — or, on a parent blocked before `verified` existed, the landing question
`record` wrote on it as `<question-id>`. Its `met` edge is written after the last
child closed, so `memory state` reads it as the parent's own state rather than
one derived from its children.

## Then the ancestor that lands

A close written here can be the last one a tree was waiting on. When this batch
wrote `met`, `cancelled` or `separated` and the read-back shows it, the objective
may have been the last open child of a parent whose draft declares a landing, and
`memory state` derives that parent `met` the moment it is, reading no draft.
`record` walks up after every close that is neither `verified` nor `blocked` for
exactly this; a close written here goes through no `record`, so this skill runs
the same walk. A
batch that left the objective `blocked` — a failure, or something still owed —
keeps it outstanding on its parent, and there is nothing to walk.

Follow "After the close: the ancestor that lands" in `agents/record.md`, resolved
against the ai-kit clone as the runtime reference says, with the objective this
batch just closed as its `<objective_id>`. It holds here as written: the same
draft lookup, the same reading of the ancestor's `open_records` in
`memory state --all --id <ancestor-id>` for an `owed` nothing has answered,
superseded or withdrawn, the same one `owed` line with its `verified` edge in
`landing-from-<objective-id>.jsonl` beside the ancestor's draft when it has none
— written with the file-writing tool, rule 8 — the same
`memory add --dir <root> --plan <plan> --batch …` with the ancestor's own `root`
and `plan`, and the same rules for an ancestor that already has one: pointed at
it with `memory link --dir <root> --type verified` rather than given a second
when its body carries every line of the draft's `## Landing condition`, and
given a new `owed` superseding it when it does not.
That `owed` record quotes nobody and settles nothing; it is the consequence of
the close the user already said go to, announced in the line shown before it.

Add to the one line of the read-back the ancestor the walk left `verified`, by
log, title and id, and the condition it now waits on, read from its own
`memory state --all --id <ancestor-id>` rather than from the exit status. A walk
that stopped before any ancestor that lands wrote nothing and adds nothing to the
line; one that stopped on an ancestor with no draft says so, naming it.
