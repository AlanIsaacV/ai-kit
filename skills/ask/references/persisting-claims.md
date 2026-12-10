# Persisting the code claims

Read by `ask` at step 6 when the person asking said, in words, that the answer
is worth keeping.

**One record per claim, never one record per answer.** The verdict is per record:
three claims bundled into one body get one verdict between them, so a rewrite that
touches the first condemns the other two, and the two that still hold can never be
reused on their own. One claim, one record, its own anchors.

**And one record per claim means *every* claim** — not the three that felt most
important, not the ones whose anchors were easiest to draw. The enumeration is not
a matter of taste: by rule 2 every code claim in the answer already carries at
least one `path:line`, so the claims to write are exactly the prose claims that
carry one, less the two already accounted for elsewhere. A claim reused unchanged
from step 2 is on disk already, and rewriting it would leave two ids for one fact.
A claim still suspect from a `changed` verdict is not yet true enough to store, and
step 7 is where it lands once the user settles it. Everything else in the answer
that pointed at a line gets its own record.

Leaving one out is the failure this rule exists for, and it is invisible by
construction. The next ask over the same ground re-explores that claim from
scratch, at full price, having been told nothing — and nothing anywhere will ever
say it was skipped, because the anchors check can only report on records that
exist. A partial persist and a complete one print the same block of `still_holds`.
There is no verdict for the claim you never wrote.

**A diagram's node labels are presentation, not claims, and are not separately
persisted**: a label reading `clock.py:6-7` is the picture pointing at a claim the
prose already made and already cited, so it earns no record of its own. If a label
names code the prose never claimed, the answer was under-cited against step 5 —
every node corresponds to something the answer cites — and the fix is a sentence in
the prose, not an extra record.

```bash
memory add --dir <target-repo> --repo-root <target-repo> --plan repo-questions --kind review-finding \
  --title "<the claim in one line, stated so it could be false>" \
  --body "Claim: <what the code does, specifically>
Question: <the question this was answering>" \
  --about <area>,<path-prefix>/ \
  --anchor <path>:<first>-<last>
```

The body carries no "read from `path:line`" line, and leaving it out is deliberate:
the anchor is a structured field and every `query` returns it with the record, so a
prose copy is one more thing to drift out of step with the anchor that is actually
checked. What the body adds is the **question**, which nothing else on the record
holds — it is what tells a later reader at what altitude the claim was made and
therefore whether it answers theirs.

Four things about that write are load-bearing:

**The title is the index.** Kind plus title in chronological order is how these are
read months later, so "Token validation rejects an unexpired token whose kid is
unknown" and not "Notes on token validation". Stated so it could be false is what
makes a later reader able to check it at all.

**The anchor is required by rule 6 and by nothing in the CLI**, and how tightly you
draw it decides whether this record is worth having. Cite the lines the claim
actually rests on — the range is what a later `changed` verdict is measured
against. Too wide and every unrelated edit inside it reports `changed`, and a
record that cries wolf gets ignored, which is worse than not writing it. Too narrow
and the rewrite that breaks the claim happens on the line after the range. Repeat
`--anchor` for a claim that rests on two places rather than stretching one range
over both.

**`--about` gets both the area and the path prefix**, ending the prefix in `/`.
That is what step 2's pair will filter by on the next ask, and a claim nobody's
filter reaches is a claim nobody reuses.

**Nothing log-derived is written**, by rule 5, and no diagram goes into a body, by
rule 11.

Then confirm what landed, rather than trusting that `add` printed JSON. Count the
answer's code claims first — that number is what this command has to reconcile
against, and counting it afterwards from the records you wrote proves nothing:

```bash
memory anchors --dir <target-repo> --repo-root <target-repo> --plan repo-questions --kind review-finding --about <exactly what step 2's pair carried> --current
```

**This is not a new filter — it is step 2's, copied.** If step 2 read with a path
prefix, this line carries that path prefix; if step 2 dropped `--about` from both
its lines, this line drops it too. It is the same rule that binds step 2's own two
lines, one step later and for the same reason: the number this command is compared
against was produced over that filter, and a check narrower or wider than the query
that set the baseline compares two sets while reading as one.

`checked` equal to `matched` says every record under the filter is anchored. A
`matched` above `checked` means something went in unanchored — say so and fix it by
writing the anchored version, since nothing already written is ever edited.

`counts.still_holds` equal to `checked` is the ordinary case and not an invariant.
A claim step 2 returned `changed` that the user never settled is still on disk and
still `--current` — step 7 supersedes it only once they confirm a revision — so it
reports `changed` here too, and it belongs in `counts`. It is expected, not a
missing claim. What this block has to show is that the records *this answer wrote*
are anchored and resolve against the code right now, not that every record under
the filter does.

`matched` is what makes the completeness rule checkable instead of merely asserted.
Step 2 reported a `matched` over this same filter before anything was written, so
`matched` here must equal that number plus one for each code claim this answer newly
made. (Step 7's revision is the one case where the arithmetic does not move —
`--current` drops the superseded record as its replacement enters, one in and one
out.)

Short by one is a claim that never landed — but **name the absent claim before
writing anything.** Set the records you wrote against the answer's cited claims and
identify which cited claim has no record. A shortfall you cannot pin to a named
claim is not an omission, and writing "the missing one" on that basis appends a
second record for a claim already on disk, which an append-only log cannot take
back: two ids for one fact, with nothing saying which is authoritative. That is a
worse outcome than the omission this reconciliation exists to catch.

Then say the reconciliation in the confirmation line — "six code claims, six
records, all `still_holds`" — because it is the only part of the persist a reader
can check after the fact, and a count one short reads exactly like a complete one
until somebody states it.
