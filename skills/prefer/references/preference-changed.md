# When the preference changed

Read by `prefer` at step 5 when the user settled that a preference changed: the
first part when the preference it replaces is live in this repository's log, the
second when it lives only at user scope.

## When it replaces one that is already there

Two commands, not one, and the second is not optional. **They are two separate
runs, with nothing captured between them:**

```bash
env -u AI_KIT_PLAN memory add --kind preference \
  --title "<the choice as it is now>" \
  --body "<why it changed, and what the previous one got wrong or outlived>" \
  --about <area>,<path-prefix>/
```

```bash
env -u AI_KIT_PLAN memory link --type supersedes \
  --from <the id the add above printed, at .record.id, pasted literally> \
  --to <the id step 1 reported as `live` for that area>
```

There is no `NEW=$(…)` around the first command, and that is not an oversight —
it is the same correction `ask` and `bootstrap` already carry for their target
paths, stated in
[the shell discipline](procedures/shell-discipline.md). The claim is
about this shape and no wider one — the
`env -u AI_KIT_PLAN` prefix in front of both commands is a different construction
and runs everywhere.

In most places that would be a formatting nit. Here it is not: these two commands
land in an append-only log, and the failure is not symmetric — the `add` half
writes a durable `preference` and the `link` half never runs, leaving the area
with two live answers and no way to take either back. That is precisely the state
hard rule 7 exists to prevent, produced by the mechanism meant to prevent it.
`add` prints the whole record, so the id is on your screen at `.record.id`. Paste
it.

**This next sentence reports a measurement rather than stating a rule**, which is
why it names shells at all: both commands were run in the form written above under
`fish` and under `sh`, and they behave identically in each, multi-line `--body`
included, leaving one live answer. What was measured is that this form survives two
shells — not that yours is one of them.

The edge runs from the new record to the one it replaces, and step 1 is what told
you which id that is — the `live` field of the area. **Without the edge both
records keep answering `--current`.** Measured, on two preferences sharing one tag:

```
before the link:  query --kind preference --about persistence --current   →   count: 2
after the link:   query --kind preference --about persistence --current   →   count: 1
```

and `areas --kind preference` names the surviving one as that area's `live` in both
states, which is exactly why the edge matters: without it the two commands
disagree, one saying there are two live answers and the other picking one by date.

**When that area's `live` is `null` there is nothing to point the edge at, so only
the `add` runs and no `link` at all** — the id you would otherwise reach for
belongs to a record something already retired. Brief because it is rare: the state
needs an `answers` or `supersedes` edge onto the last preference in an area, and
nothing in this repository writes one. It was produced to measure it, and it comes
back `records: 1, live: null` with a per-area `query --current` of `count: 0`.

## When what it diverges from lives only at user scope

The pair of commands above works because both ids are in this repository's log.
When the preference the repository disagrees with came from user scope, they are
not — and the shape that suggests itself is the one to refuse.

**The `supersedes` is written here and points here, or it is not written.** The new
preference is an ordinary repository-scope `add`, promoted in step 6 like any
other, and the old user-scope record is left exactly as it is. What that produces
is the split — Goose in four repositories, Atlas in this one — which is the true
state of the user's log and the thing step 1 is built to report.

Two shapes to refuse, both of which the CLI accepts at exit 0:

```
link --from <new repo id> --to <user-scope id>       edge written into this log,
                                                     joining an id this log does
                                                     not contain. `validate`
                                                     answers ok: true, problems: []
link --scope user --from … --to <user-scope id>      edge written into the user log,
                                                     retiring whichever repository's
                                                     adoption that id belongs to
```

The second is the worse one and the easier one to reach for, because it looks like
keeping the user log tidy. Measured: superseding a promoted adoption from the user
log drops that area from one repository to none, and the record left answering
`--current` was one written straight at user scope with no `origin.repo` at all.
A session standing in this repository has just retired what a different repository
recorded, on evidence from neither.

If what the user means is that their *own* preference changed everywhere and not
just here, say what this run can do — record it here and promote it, so their next
run in each of the other repositories sees this repository disagreeing with them —
and leave the rest to a run standing in those repositories. That is the same
boundary the whole skill keeps: it records the repository it is in.
