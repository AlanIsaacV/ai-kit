# Invoked from `plan`

Read by `debug` when `plan` invoked it, holding the symptom, the tree slug and
what `explore` established: the first part at step 1, under **When `plan`
invoked you**, the second at step 3.

## Taking what `plan` handed over — step 1

`plan` routes here from its own step 1, and when it does it arrives holding three
things you would otherwise pay for again: the symptom as the user stated it, the
tree slug it already resolved, and whatever `explore` established for it. Take
all three as given. Do not run the readback above — the user just discussed this
symptom, and asking them to confirm it a second time is how they learn to skim —
and do not re-derive the slug; `plan` will write its objective under the one it
handed you. Carry its findings into step 3, where they go in as `prior_findings`
rather than as a fresh exploration.

Everything else in this step still runs. The log read in particular: `plan`'s own
step 1 reads objectives, not hypotheses, so what a previous session already ruled
out on this surface is exactly what neither of you knows yet.

## `prior_findings` — step 3

`prior_findings` is what stops the plan-initiated path from paying twice. Handed
them, `explore` revalidates each one against the repo before exploring anything
new and returns `revalidated` alongside its own `findings`, one verdict per
inherited claim: `still_holds`, `changed` or `could_not_check`. A claim that
still holds is a file nobody reads twice, and the other two verdicts are where
your own looking starts. Leave the field out when the symptom came straight from
the user — there is nothing to revalidate.
