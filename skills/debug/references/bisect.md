# Bisecting in a scratch clone

Read by `debug` at step 4 when there is a revision where the behavior was
correct and a command that decides good-or-bad by its exit code.

"It used to work" is a fact with a commit range in it, and `git bisect` finds the
commit for you in log₂ steps instead of you reading them one at a time. It is
worth reaching for whenever two things hold: a revision where the behavior was
correct, and a command that decides good-or-bad by its exit code.

Bisecting moves `HEAD`, so it does not run in the repository under investigation
— hard rule 6 has no exception for "but only the working tree". It runs in a
clone in scratch, which reads that repo and writes nothing to it. The scratch path
is printed and pasted rather than captured, for the reason the loop-repo
derivation above gives, and it is spelled in angle brackets rather than as
`$SCRATCH` notation because an unsubstituted `$SCRATCH` expands to nothing and
points the clone at `/bisect`, while angle brackets cannot run unsubstituted at
all:

```bash
mktemp -d
```

```bash
git clone --no-hardlinks <repo_root> <the path mktemp printed>/bisect && cd <the path mktemp printed>/bisect
git bisect start <known-bad-rev> <known-good-rev>
git bisect run <command that exits 0 when good and non-zero when bad>
```

Three things decide whether this pays: the check has to be **fast**, because it
runs about a dozen times; it has to be **the symptom** rather than something
adjacent, or you will bisect your way to the commit that changed the adjacent
thing; and the range has to actually build at every point in it, which is what
`git bisect skip` is for on the commits that do not.

When a clone is not workable — the build needs credentials, the repo is enormous,
the symptom only appears against production data — say so and do not improvise a
way around hard rule 6. Read `git log` in place instead, narrowed to the files
step 3 pointed at, and treat what you find as `code-read`. The commit that
`bisect` would have named is a hypothesis like any other, and "run a bisect" can
be handed to `plan` as work when it is worth its cost.
