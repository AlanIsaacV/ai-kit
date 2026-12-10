# A withheld rationale read

Read by `ask` at step 3 when one of its log reads comes back `truncated: true`,
its records withheld above the count threshold.

**A rationale read breaches the count threshold easily, and the response is to
narrow rather than to raise it** — the same discipline step 2 applies to its pair.
Three kinds over a surface with any history is enough: measured against this
repository's own log, `--kind adr,decision,gotcha --about tools/memory/ --current`
returns `count: 197`, `returned: 0`, `truncated: true`, which is no records at all at
exit 0. So narrow — one kind at a time, a tighter `--about`, or the phrase through
`search` — because the alternative reads worse than it sounds: `--limit N` hands
back the N most recent and reports only *how many* older matches it dropped, so a
decision taken two years ago is absent from the answer with nothing naming it, and
an ADR is exactly the record whose age is no argument against it. A wide
`--threshold` is the same trade paid in context instead: every body loaded into this
thread so that one of them can be cited.

`--fields` and `--body-lines` are not a fourth way of narrowing and will not get a
withheld answer back: the threshold counts what matched before any projection runs,
so the same query with `--fields id,title --body-lines 0` still reports
`count: 197`, `returned: 0`, `truncated: true`. What they change is how much of each
record costs you something once records do come back — which is what makes the wide
read affordable in the one case where narrowing would lose the answer:

```bash
memory query --dir <target-repo> --kind adr,decision,gotcha --about <area> --current \
  --threshold -1 --fields id,kind,title,at --body-lines 0
```

That is the trade rejected above with the body cost taken out: over those same 197
records, 45 KB of titles and dates against 414 KB of bodies. It answers a different
question, and only that one — *what exists on this surface*, every match named with
the date rule 2 makes you cite, none of them read. Pick the few that bear on the
question and read those whole by id, below.
