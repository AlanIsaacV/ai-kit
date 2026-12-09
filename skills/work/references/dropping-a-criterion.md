# Dropping or changing a criterion

Read by `work` at step 4, when the user wants a criterion dropped or changed at
the gate, and at step 8, when the user drops one in triage. The first part is
step 4's, the second step 8's.

## At the gate — step 4

**Dropping a criterion is not changing one, and it does not go through `plan`.**
If the user says a criterion is unreachable, or that it stopped making sense, and
they want it gone — not easier, not reworded, gone — take it here: say back which
one in its own words, write the `decision` below, and run the objective against
what is left.

```bash
memory add --plan <tree-slug> --kind decision \
  --title "Dropped a criterion before execution: <the criterion in a few words>" \
  --body "<the criterion, quoted from the draft>

Dropped because: <the user's own reason, in their own words>" \
  --about <areas>
```

That is safe where an edit is not, and the asymmetry is the whole of why it is
allowed: **a criterion that is gone grades nothing.** A criterion that was made
easier is graded, against a bar that moved after somebody had an interest in
where it sat, and comes back green. There is no version of dropping that reports
a pass it did not earn — the count of criteria goes down, the record says who
dropped it and why, and `verify` never sees it. The freeze is a defense against
this thread grading itself, and this thread cannot drop anything: only the user
can, only in words, and only with their reason on disk.

Do it before the freeze where you can, so the `decision` step 4 writes already
holds the list the turn actually runs against. Dropped after the freeze, it is the
same record and step 8 is where it lands.

Feedback that **changes** a criterion is still a **supersede, not an edit**. The
criteria sit in the objective's own record and in the `decision` its approval
pointed at, both append-only, and neither ever moves — so changing a criterion
means writing a **new objective that supersedes this one**, not correcting the one
in front of you. That is the same mechanism step 3 names for a resumption and the
same one the resumption paragraph below names for a second freeze; this is where
it gets used.

Route it to **`plan`**, which owns criteria authorship: invoke the `plan` skill in
this same conversation, say plainly that this is a supersede, and give it the
objective you are on, the criterion, and what the user said about it. It writes
the new objective, links it over the old one and gets its criteria approved. Then
read that objective's draft and come back through step 3 against it — the
objective this turn executes is now the new one. Do not ask `plan` to edit the
criteria of the objective you came in with: the record and the freeze cannot be
rewritten, so there is nothing there for it to edit.

`work` never authors or edits a criterion — the thread that will be graded does
not draft what it is graded against, the same reason `verify` runs in a subagent
that did not write the code. Feedback about the rest of the draft you can take
here, on the terms step 3 already set.

## In triage — step 8

**A criterion that stopped making sense is dropped here, by the user, exactly as
step 4 drops one.** `not-met`, `unverified` and `untestable-as-written` all carry
a reading nobody has while writing criteria: the criterion itself was wrong. Put
that beside fixing it, in these words, because the difference is the whole point:

> ¿Esto lo arreglamos, o el criterio ya no tiene sentido?

That is the question for `unverified` and `untestable-as-written`. A `not-met`
gets the one below instead, which keeps this drop and adds a third exit.

A drop travels to step 9 in `triage_outcome` — the criterion quoted, their
reason in their own words — and `record` writes the `decision`. **You do not
decide this, and you do not lean on a criterion that merely came back hard.** A
criterion this thread talked the user out of is a criterion this thread graded
itself against, which is the single thing the freeze exists to prevent.
