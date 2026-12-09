# The debug hypothesis

Read by `work` at step 9 when the objective came out of a `debug` investigation,
to fill `confirmed_hypothesis` in the handoff to `record`.

`confirmed_hypothesis` is filled **only** when this objective came out of a
`debug` investigation, and then with the hypothesis record's id and its claim —
nothing else, and never a note explaining that `debug` did not run. Read both off
the log rather than off your memory of the conversation: `plan` linked the two with
a `caused_by` edge, and two calls turn that edge into the id and the claim.

```bash
memory edges --from <objective-id> --type caused_by
memory query --id <the id in the to field of that edge, pasted literally> --fields id,kind,title,body --body-lines 1
```

`edges` returns edges and nothing else — no record at either end, no bodies — and
what bounds it is `--from`, `--to` and `--type`. Not the plan: `--plan` on it is
refused outright with `plan_not_on_edges`, and an `AI_KIT_PLAN` in the environment
is ignored rather than applied, so the answer spans the whole log and `--from` is
the only thing keeping it to this objective. A read that walked out from the id
instead would come back with the full record of every node it reached, in either
direction and at any edge type, when what this step needs is one id out of one
edge.
