# The you-run handover

Read by `work` at step 8 when step 6 handed a `you-run` criterion over.

**A `you-run` criterion is asked about, never assumed.** Step 6 hands it over
unresolved by construction, so it gets named here: the criterion, the script and
the instructions `implement` left in `.ai-kit/plans/<slug>/manual-checks.md`,
and the question of what happened when they ran it. Their answer travels to step
9 in `triage_outcome` in their own words, which is what puts it in the closing
record — this thread writes nothing about it itself.

**No answer is not a pass, and this is where that stops being a sentiment.** The
criterion is still `handed-over`, nobody has run it, and the objective does not
close `met` on it. There are exactly three ways out, and the user picks one in
words, in this round:

- **They ran it and it passed.** The criterion is met. Carry what they observed
  to step 9 in their own words.
- **They ran it and it failed.** That is a `not-met` criterion, with what they
  observed as its `measured`, and it takes the three exits above like any other.
- **It is not going to be run.** That is a decision, and it is kept as a
  `wont-fix` in their own words like any other "not worth it" — and once that is
  on disk the criterion stops holding the objective, because what closes it is
  now a choice somebody made instead of a check nobody ran.

Silence is none of the three, and it is no longer this thread's to resolve by
moving on. It leaves the criterion `handed-over`, and step 9 closes the objective
`verified` on the `owed` record naming the unrun check — the objective staying
open and the ask coming back at the top of the next turn, which is what step 1's
ledger is for. Seven of these in a row closed `met` because the default in this
round was to carry on; the default is now that the objective waits.
