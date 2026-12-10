# Revising a claim

Read by `ask` at step 7 when a claim whose anchor came back `changed` was
re-explored in step 4 and the user confirms its revision.

The one case that writes is a claim whose anchor came back `changed`, which step 4
re-explored, and whose revision **the user confirms**. Then it is a new record
superseding the old, exactly the way a re-anchored `gotcha` is:

```bash
memory add --dir <target-repo> --repo-root <target-repo> --plan repo-questions --kind review-finding \
  --title "<the claim as it is true now>" \
  --body "Claim: <what the code does now>
Question: <the question this was answering>
Revised because: the previous claim's anchor came back changed at <path:line>" \
  --about <area>,<path-prefix>/ \
  --anchor <path>:<first>-<last>
```

```bash
memory link --dir <target-repo> --type supersedes \
  --from <the id the add above printed, at .record.id, pasted literally> \
  --to <old-id>
```

Two runs, with nothing captured between them, for the reason the target-path
derivation above gives — and here the stakes are higher than a failed
derivation. The edge runs from the new record to the one it replaces. Without it
both records answer the same `--current` query and a later ask cannot tell which
one describes the code — with it, the stale citation stops being checked the
moment the replacement exists. The old id is not repeated in the body for the
same reason the anchor is not: the edge is what carries it, and
`memory edges --from <new-id> --type supersedes` reads it back — the edge on its
own, with no record attached to either end, bounded by `--from` and `--type` and by
nothing else. What the body adds is *why* the revision happened, which no edge
holds.

The user's confirmation is not a formality. A `changed` verdict says the lines
moved, not what is true now, and writing a revision they never agreed to would put
this skill's own reading on disk as though somebody had checked it.
