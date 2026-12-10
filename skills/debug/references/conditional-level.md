# The conditional level

Read by `debug` at step 8 when the one attempt at a level comes back
`could-not-test`, and at step 9 when a candidate fix removes a claim of the
conditional level: the first part at step 8, the second at step 9.

## The claims beneath a `could-not-test` attempt — step 8

**When the attempt comes back `could-not-test`, and only then, the claims beneath
it are tested before the descent ends.** `could-not-test` says nothing about
whether the claim is true — only that the observation that would separate it is not
available — and the claims the split put beneath it may each be observable on their
own. Ending there would hand `plan` a chain that stops above a claim the evidence
already shows. So write the `could-not-test` record, unlinked like a rejected one,
and then test each claim beneath it by steps 5 and 6: its own single-variable
experiment and its own record. What counts as `confirmed` is exactly what it is in
steps 5 to 7, and circumstantial evidence still confirms nothing. The claims that
come back `confirmed` form the **conditional level**: each confirmed on its own
evidence, and joined to the chain only through a link nobody could confirm. Join
each of them to the `could-not-test` record, and never with `caused_by` — that edge
joins confirmed causes, and the link between these claims and the chain is exactly
what was not confirmed:

```bash
memory link --dir <loop-repo> --type relates_to --from <could-not-test-hypothesis-id> --to <conditional-hypothesis-id>
```

Its `--dir` is the loop repo, like every other command here. There is at most one
conditional level, and the descent goes no further below it: every claim under it
would rest on a link nobody saw. Write down, for the handoff, **the observation that
would join it to the chain** — the one the `could-not-test` record says was
missing. A claim beneath that comes back `rejected` or `could-not-test` gets its
record and no link, and none of these tests counts toward rule 4's three, for the
same reason the attempt does not. A `rejected` attempt gets none of this: a claim
that was ruled out leaves nothing beneath it to carry.

## A fix that removes a conditional claim — step 9

**A conditional level does not move a fix's layer.** The layer is computed on the
confirmed chain, the levels joined by `caused_by`, and the conditional level is not
in it: a fix that removes one of its claims removes no confirmed level, so by the
test above it is a `mitigation` when it reduces a confirmed level and a `patch`
when it reduces none. What it would be if the untestable link were confirmed goes
beside the layer, as `would be root if: <observation>`, carrying the observation
step 8 wrote down for that level. It is a field on the candidate, not a fourth
layer: the three layers still split every fix between them with none left over,
and a candidate whose field is filled reaches `plan` at its computed layer with the
condition that would change it in plain sight.
