# Old-titled owed questions

Read by `inbox` at step 2 and step 3 when the objective carries an
`open-question` titled "Nobody reported a result for the handed-over criterion:
…" or "The landing condition has not happened: …": blocked on one with no `owed`
in its `open_records`, or `verified` with one beside its `owed` record.

## Where they come from

Objectives closed before `verified` existed were blocked on an `open-question`
titled "Nobody reported a result for the handed-over criterion: …" or "The landing
condition has not happened: …", and those were migrated: each debt moved into an
`owed` record that supersedes the old question, on the objective that now waits
for it. One still listed as `blocked: open-question: …` under such a title is in a
log the migration did not cover; it is owed all the same, and step 3 closes it the
way it always has.

## What a `verified` objective owes besides its `owed` record

Any `open-question` in
`open_records` titled the old way below that the same sentence settles is owed
too, and is settled on the same line.

## What a `blocked` objective owes

**A `blocked` objective closed before `verified` existed owes its owed
questions**, and has no `owed` in `open_records` — that is how the two are told
apart. They are picked out of `open_records`: the one the objective is blocked on,
and any other `open-question` naming a handed-over criterion or the landing
condition — `record` titled them "Nobody reported a result for the handed-over
criterion: …" and "The landing condition has not happened: …". The landing
question is not a handed-over criterion and stands on its own. On a parent it is
the only owed question there is, and it derives from the parent itself, so the
parent's `open_records` carry it exactly as an executable objective's do.

## What the write is

On a `verified` objective, or one blocked on owed questions:

- **It worked, and nothing the objective owes is left.** Every debt its `owed`
  record names, or every owed question, is among what their words settle, and the
  landing condition has happened — in their words, or already when the work was
  delivered. One `decision` quoting them, an `answers` edge on the `owed` record
  or on each question, and `met` after them. On a `verified` objective the `met`
  is what moves it: answering its `owed` record does not release `verified` on its
  own, and without the `met` the objective stays `verified` with its debt settled.
- **It worked, and something is still owed** — another handed-over check they did
  not speak to, or a landing condition above what they reported. On a `verified`
  objective this is not written here: say what its `owed` record still names that
  their words did not settle, and write nothing until they report the rest. On an
  objective blocked on owed questions, the `decision`
  answers what they settled and carries no `met`. When the question the objective
  is blocked on is one this write answers, the objective gets a fresh `blocked`
  edge to what is still owed: to the remaining `open-question` with `memory link`
  after the batch, or, when what is owed is a landing condition no question names
  yet, to a new `open-question` on a second line of the same batch. Answering a
  blocking question releases the block by itself: without the fresh edge the
  objective falls back to the state it had before it was blocked —
  `approved_for_execution`, listed with `start`, if it had been approved,
  `planned`, listed with `approve`, if it never was — not on what is still owed.
  A parent falls back further: with the block released and its children all
  closed, it reads `met` derived from them, so the
  fresh edge is what keeps a parent waiting on the rest of its landing.
- **It failed.** The `decision` answers the `owed` record or the question with
  the failure, and the objective gets a fresh `blocked` edge to a new
  `open-question` naming what failed,
  on the second line of the same batch. The objective stays open and the listing now
  says what it is really waiting on — a fix, not a run.

## The batch, on step 3's line for a `verified` objective

An old-titled owed question the
same sentence settles takes one more `answers` edge on this line, before `met`.

## The batch, on an objective blocked on owed questions

It worked, nothing left, on an objective blocked on owed questions:

```jsonl
{"kind":"decision","title":"Handover reported done: <what they ran or did, in one line>","body":"The user's words: \"<verbatim>\"\nSettles: <each question id and title>.\nLanding condition: <as the draft states it>.\nOutcome: met.","about":["handover","<objective-slug>"],"edges":[{"type":"derives_from","to":"<objective-id>"},{"type":"answers","to":"<question-id>"},{"type":"met","from":"<objective-id>"}]}
```

One `answers` edge per settled question. When something is still owed, the same
line without the `met` edge and with `Outcome:` saying what is left.

When the case above needs it — the objective was blocked on a question this batch
answered, and the one still owed already exists — the fresh edge is one more run:

```bash
memory link --dir <root> --type blocked --from <objective-id> --to <the remaining question id>
```
