# A PR

Read by `review` at step 2 when the input is a PR: `123`, `#123` or a URL ending
in `/pull/123`. The second part is read at step 3 when the PR is reviewed whole.

## Resolve the PR — step 2

Resolve the GitHub repository from the target, unless the URL already names it:

```bash
git -C <target-repo> remote get-url origin
```

Read `<owner>/<name>` off what it prints. No `origin`, or a remote that is not on
GitHub, stops the run and asks for the PR's URL. `--repo` goes on every `gh` call,
so nothing depends on where this shell is standing.

```bash
gh pr view "<number>" --repo "<owner>/<name>" --json number,title,body,baseRefName,baseRefOid,headRefName,headRefOid,changedFiles
```

**A failure stops the run**, and no agent is launched: a PR that does not exist, a
`gh` with no access, a missing `gh`. Name the PR and repeat what `gh` said.

> No pude leer el PR `<number>` de `<owner>/<name>`: `<lo que dijo gh>`. No lancé
> ningún agente.

`changedFiles` at 0 stops the same way, with the no-changes message. Keep `title`
and `body`: they are what the change declares, and step 4 hands them on.

**A PR whose two commits are local goes through Topics.** Ask for each, one call
per commit so that a failure says which one is missing:

```bash
git -C <target-repo> cat-file -e "<baseRefOid>^{commit}"
git -C <target-repo> cat-file -e "<headRefOid>^{commit}"
```

Both exit 0 when both are local. Then the head is `headRefOid` and the base is
what this prints, the commit GitHub's own diff of the PR starts from:

```bash
git -C <target-repo> merge-base "<baseRefOid>" "<headRefOid>"
```

Run the diff check from step 2 with that base and head, and go to **Topics**.
On a map or a topic it goes the way a range does, and the PR number stays what the
readback and the report name. When Topics prints its one line, the PR is reviewed
whole: the readback Topics said, with this base, is the PR's only one and is not
said again, a `tema` named with it changes nothing, and step 3 reads it from
GitHub, whose diff starts from this same commit.

**Otherwise the PR is reviewed whole**, whether a commit is missing or
`merge-base` printed nothing: the base is `baseRefOid` and the head is
`headRefOid`, a `tema` named with it changes nothing, and step 3 reads it from
GitHub. Say the same readback line, then go on to step 3.

## The diff and the code from GitHub — step 3

A PR that did not go through Topics
reaches here without one, and makes it now:

```bash
mktemp -d
```

`<work-dir>` is the path it printed, pasted literally from here on, and the rest
holds as Topics says: if that path sits under `<target-repo>`, stop, and it is the
only place this skill writes.

For a PR reviewed whole, the diff comes from GitHub, and the code comes over
`gh api` as a tarball of the exact head commit, because a `git fetch` would write
to `.git`:

```bash
mkdir "<work-dir>/code" &&
gh pr diff "<number>" --repo "<owner>/<name>" > "<work-dir>/change.diff" &&
gh pr diff "<number>" --repo "<owner>/<name>" --name-only > "<work-dir>/changed.txt" &&
gh api "repos/<owner>/<name>/tarball/<headRefOid>" > "<work-dir>/head.tar.gz" &&
tar -xzf "<work-dir>/head.tar.gz" --strip-components=1 -C "<work-dir>/code" &&
rm "<work-dir>/head.tar.gz"
```

**When any of these blocks fails, go to step 10's cleanup and stop**, repeating
the error, with no agent launched. GitHub refuses the diff of a very large PR; when
that is what happened, say so and offer the range, if the branch is local.
