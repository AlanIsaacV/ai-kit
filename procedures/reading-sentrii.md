# Reading sentrii for a trii repository

Where a skill states its own rule for something this file leaves open, the skill's rule governs.

A trii repository keeps part of its memory in sentrii — its cases, hypotheses,
proposals and causes — and a read of its log that skips sentrii misses what was
already recorded there.

- Take the repository's `owner/name` from
  `git -C <repo_root> remote get-url origin` by the rules of `memory`'s
  `RepoName`: GitHub only, the scheme or the `git@github.com:` prefix stripped,
  and a trailing `.git` stripped. `RepoName` keeps the remote's case; compare the
  owner with `trii-co` without regard to case.
- Only when it comes out `trii-co/<name>`, make one call, in the orchestrating
  thread, because `explore` has no cerberus-gw tool:

  ```
  mcp__cerberus-gw__sentrii_query
  entity: trii-co/<name>
  current: true
  edges: false
  fields: [id, kind, title, recorded_at]
  ```

- `edges: false` keeps the answer small enough to hold inline — the largest
  repository answers 8.5k characters without its edges and 73.7k with them.
- There is no `limit`, because `limit` keeps the oldest records and drops the
  newest.
- Cite each record as `sentrii:<id>` with its `recorded_at` date.
- When it answers no records, say so in one line and go on without sentrii;
  never retry it without `edges: false`.
