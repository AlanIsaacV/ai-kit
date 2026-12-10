# A log that already holds records

Read by `bootstrap` at step 1 when the count printed `log-has-records`.

Then read what the log already holds, because on a repository the loop has seen
before this is where half the `CLAUDE.md` comes from and none of it should be
re-asked:

```bash
memory query   --dir <target-repo> --kind gotcha --current
memory anchors --dir <target-repo> --repo-root <target-repo> --kind gotcha --current --verdict changed
memory query   --dir <target-repo> --kind adr,decision --current
```

No `--plan` on any of the three: a constraint or a decision about this repository
may have been written under any tree, and bounding by one would hide exactly the
record that matters. The first two lines carry the same filter as each other, and
that identity is the point — a query narrower than the check verdicts records
nobody loaded, and a check narrower than the query loads records nobody verified.
`--verdict changed` is not part of that filter and does not break it: `anchors`
matches, checks and counts before the flag decides which records to hand back, so
`matched`, `checked` and `counts` still answer for every gotcha the filter
admitted and only `records` gets shorter, with `returned` saying by how much. What
comes back is the set this round has to put in front of the user.

**Read `truncated` before you say anything about what came back.** These queries
are deliberately unbounded by tree, which is exactly the shape that breaches the
withholding threshold — `memory kinds` reports it as `25`. Above it, `query`
returns `count: N`, `returned: 0`, `truncated: true` at exit 0, which is a log
full of records that this round has not read and which reads, at a glance, like an
answer. On a repository the loop has worked in for a while that is the likely
outcome, not the exotic one.

When it breaches, **narrow it — do not raise the limit and do not raise the
threshold**. Add `--about` with the path prefix of the surface you are about to
document (a tag ending in `/` matches by path prefix) and run the pair again, or
take one kind at a time, or reach for `memory search --dir <target-repo> "<a
distinctive phrase>"`. Narrow **both** the `query` and the `anchors` line
together, by the identity rule above. Raising `--limit` instead hands back the N
most recent and reports only how many older matches it dropped, and an `adr` is
exactly the record whose age is no argument against it. A wide `--threshold` is
the same trade paid in context: every body loaded into this thread so that one of
them can be cited in a `CLAUDE.md` pointer.

The threshold is `query`'s alone. `anchors` has no `--threshold` flag and never
withholds anything, so unfiltered it is the line that quietly gets long: every
gotcha it matched, each with every anchor it checked. `--verdict changed` is why
the line above is short instead: it hands back the records whose cited lines have
moved and drops the rest, and on a repository with any history behind it the ones
that moved are the small minority. Nothing is hidden by that, and you can see as
much on your own log — run the line with the flag and without it and `matched`,
`checked` and `counts` come back the same in both answers, because all three are
computed before the verdict filter is consulted. What the filtered answer adds is
`returned`, the number of records it kept out of the ones it checked.

What comes back does three things. A `gotcha` already on disk — every one of them,
named by the `query` line whatever its verdict — is one you do not re-interview
and do not re-write. A `gotcha` in the `anchors` answer is one whose cited lines
were rewritten, and it is named to the user in this same round, with its title and
its `path:line`: nobody can tell from a hash whether the constraint still binds,
and this is the one moment somebody who knows the repo is in the conversation. A
`could_not_check` belongs in that same conversation and the flag does not hand it
to you — `--verdict` takes one value, so read `counts.could_not_check`, and when
it is above zero run the `anchors` line again with `--verdict could_not_check` in
place of `--verdict changed`. An `adr` or a `decision` on this repository is a
candidate invariant for the `CLAUDE.md` — as a pointer to the record, by step 7,
never as a copy of its text.

Say in one line what these returned, including nothing. On a repository the loop
has never seen, nothing is the ordinary answer, and a filter that ran and found
nothing is different from a step that was skipped. **A `count: 0` is the only
thing that means nothing came back**: a `truncated: true` means the opposite and
must never be reported as an empty log, and `count: 0` itself cannot distinguish
*nobody wrote anything here* from *there is no log here* — what you know is that
the query came back empty, and that is what to say.
