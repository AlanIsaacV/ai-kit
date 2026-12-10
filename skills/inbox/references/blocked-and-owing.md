# A blocked objective that owes

Read by `inbox` at step 2 and step 3 when the objective is `blocked` and its
`open_records` carry an entry of kind `owed`: the first part where step 2 reads
it, the rest where step 3 closes it.

## What it owes — step 2

When its `state` is `blocked`, no `verified` edge names what it owes: a `blocked`
close that also left a landing or a handed-over check unreported wrote the `owed`
beside the wall with no state edge on it. It is the entry of kind `owed` in
`open_records`, and its `id` there is the `<owed-id>` the same `memory query`
reads whole.

## What it owes — step 3

**A `blocked` objective with an `owed` in `open_records` owes what that record
names**, read with the `memory query` in step 2; keep its id in hand. `record`
wrote it beside the wall on a `blocked` close that also left a landing or a
handed-over check unreported. The question the objective is blocked on — the one
step 1's listing shows it under — is that wall: it is not owed, and nothing this
skill writes answers it.

## What the write is

On a `blocked` objective that owes through an `owed` record, the wall is still
there whatever the user reports, and no write here takes the objective out of
`blocked`:

- **It worked, and nothing its `owed` names is left.** One `decision` quoting
  them, an `answers` edge on the `owed`, and no state edge: no `met`, because the
  wall still stops the work and a `met` would close the objective over it. The
  `blocked` edge points at the wall question, not at the `owed`, so answering the
  `owed` leaves it standing: the objective stays `blocked` on its wall, owing
  nothing.
- **It worked, and something is still owed** — the same as on a `verified`
  objective: say what the `owed` still names that their words did not settle,
  and write nothing until they report the rest.
- **It failed.** The `decision` answers the `owed` with the failure, as on a
  `verified` objective, and a new `open-question` naming what failed goes on the
  second line of the same batch with a `blocked` edge from the objective: the
  block is re-pointed at the failure. The latest `blocked` edge is the one the
  objective reads, so it is listed blocked on the failure; the wall question stays
  open and unanswered, and its own `blocked` edge stays in the log. When a fix
  answers the failure question, that block is released and the objective falls
  back onto the edge to the wall, still `blocked` while the wall stands. Left
  without the `blocked` edge, the failure would be a question nothing waits on,
  and clearing the wall would let the objective fall back past it.

## What is shown

On a `blocked` objective that owes through an `owed` record, it says it stays
`blocked`, and on what:

> Voy a responder, en `<repo>` — `<objective title>` (`<objective-id>`):
> - `<owed-id>` — `<its title>`
>
> Sigue `blocked` en "<the wall question's title>": eso no lo resuelve esto.
> Con tus palabras: "<their sentence, verbatim>". ¿Lo escribo?

For a failure there, the last line before the quote names the new question and
says the objective will be blocked on it, with the wall still open behind it.

## The batch

It worked, nothing left, on a `blocked` objective that owes through an `owed`
record — no state edge, so the objective stays blocked on its wall:

```jsonl
{"kind":"decision","title":"Owed reported done while blocked: <what they ran or did, in one line>","body":"The user's words: \"<verbatim>\"\nSettles: <the owed id> — <the owed title>.\nLanding condition: <as the draft states it>.\nOutcome: still blocked on <the wall question id> — <its title>; nothing is owed.","about":["handover","<objective-slug>"],"edges":[{"type":"derives_from","to":"<objective-id>"},{"type":"answers","to":"<owed-id>"}]}
```
