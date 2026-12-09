# The verified or blocked close, and the ancestor that lands

Read by `work` at step 9: the first part when the close is `verified` or
`blocked`, the second after any other close when `record`'s `edges` carry a
`verified` edge whose `from` is not this objective — an ancestor left waiting on
its landing.

## The `verified` or `blocked` close

**`met` is unavailable while anything this objective still owes is unrun.** Two
things put it there, and both resolve the same way:

- a criterion still `handed-over` after step 8's round, and
- a `## Landing condition` above `worktree` that has not happened yet — the one
  the landing check above stated rather than performed.

Either one, or both, and nothing else between the close and `met`, and
`closing_state` is `verified`: `record` writes one `owed` record deriving from the
objective that names each debt in its body, and a `verified` edge to it. It writes
no `open-question` and no `blocked` edge for those debts. `blocked` is not this:
it stays for what step 5 writes, an external wall or a question that stops the
work. `closing_state` is `blocked` only when an open question stops the work at
this close, and `record` puts the edge on the `open-question` that names it —
which may be one already on disk — the one step 5 wrote or a carried-in one —
linked by its id rather than written again — never for a landing or an unreported handover, which
are `verified`. A `blocked` close that also leaves one of those debts unpaid does
not lose it: `record` still writes the `owed` record naming it, beside the
`blocked` edge and with no `verified` edge to it, so the debt stays on the
objective's `open_records` while the question holds the work.

**A criterion the user accepted as not-met in step 8 does not take `met` away.**
It is not unrun: it ran, it failed, and the user chose to close on it in their own
words. On its account `closing_state` is `met`, and the failure is not lost in
it — `record` names that criterion in the closing `review-finding` with its
`measured` value and what the user said, out of `triage_outcome`.

`verified` is an **open** state in this log rather than a closing one, which is
what makes this a pause and not a failure: the objective keeps its approval, it
stays a candidate for `--current`, it holds its parent open the way any open child
does, and `memory state --text` lists it with an `owe:` line carrying its `owed`
record's title — not a `blocked:` line — in its root's block, as the root's own
line when it is the root. That listing is the ledger step 1 reads at the top of
the next turn, which is when this gets paid. Nothing reads `verified` as `met`: it goes to `met` only
on the user's word.

Say it in one line, as a pause rather than an apology and never as a question,
and **hand over what closes it**: one sentence to `inbox`, whether the objective
has a `parent` or not. `inbox` writes one `decision` quoting the user that answers
the `owed` record, and the `met` on a later line, and then runs the walk `record`
runs to the ancestor that lands. A raw `memory link --type met` is not offered,
for a root either: it leaves the `owed` record unanswered forever, and on an
objective with a parent it runs no walk, so a parent whose deploy never happened
would read `met` derived from its children:

> El objetivo queda `verified` esperando `<el chequeo o el aterrizaje>`: el código
> está hecho y verificado, y lo que falta lo debés vos. Aparece en su propia
> sección de `inbox`, no entre los bloqueados. Cuando lo corras o lo despliegues y
> esté bien, cerralo con `inbox` — "lo desplegué y funciona" alcanza, no hace
> falta abrir una sesión para esto.

**When `## Premise` names the cut itself as its falsifier, that landing is the
premise's verdict as well as the objective's arrival**, so name the other answer
in the same breath:

> Y si cuando lo despliegues resulta que la premisa era falsa — que no le sirve a
> nadie, que no era esto lo que hacía falta — no lo cierres `met`. Decímelo y lo
> cerramos `cancelled`, que es el resultado más barato que puede tener esto.

**Reopening a session to say "it worked" is waste, and this is what removes it.**
The debt is real and it holds the objective open, but paying it is one sentence
to `inbox` by the person who already ran the check — not a turn that reloads the
tree, re-reads the draft, re-reads the log and spends a whole context to write a
single edge. Step 1's ledger is for the checks they never got to, not for the
ones they did.

## An ancestor left waiting on its landing

**An ancestor this close left waiting on its landing gets one line of its own.**
Any close but `verified` or `blocked` can leave one there: a parent whose last
open child closes `cancelled` or `separated` derives `met` from the children it
counts as done just as it does after a `met`, and `record` walks up after all
three. A `verified` or `blocked` child stays outstanding on its parent, so after
either close there is nothing to walk.
When the parent has nothing outstanding and its draft declares a landing above
`worktree`, `record` wrote it an `owed` record naming the landing and a `verified`
edge to it instead of leaving it to read derived `met` — or did that on a further
ancestor, when the parent declares no landing and itself counted as done. Which
one is in `record`'s `edges`: the `verified` edge whose `from` is not this
objective. The parent's state above says `verified` when it was the parent; for a
further ancestor, `memory state --id <that ancestor's id>`. Say it in one line,
naming the condition as that ancestor's draft states it, and hand over the close
the way the `verified` close above does:

> `<título del ancestro>` queda `verified` esperando `<el aterrizaje, como lo dice
> su draft>`: sus hijos están cerrados y verificados, y lo que falta lo debés vos.
> Aparece en su propia sección de `inbox`, no entre los bloqueados. Cuando haya
> pasado, decíselo a `inbox` — "lo desplegué y funciona" alcanza — y lo cierra
> desde ahí, sin abrir una sesión.

`inbox` is the door because the ancestor has no closing record of its own to
point a `met` at: it writes the `decision` quoting the user that answers the
ancestor's `owed` record, and the ancestor's `met` on a later line pointing at
that `decision`. That holds for a root ancestor too: a raw `link` would leave the
`owed` record unanswered. Nothing is asked here either — the children are done and
the tree is waiting on an act that is not this session's.
