# The memory log

Where a skill states its own rule for something this file leaves open, the skill's rule governs.

State lives in an append-only log, read and written only through the `memory`
CLI. Never edit the log by hand.

- The surface is twelve commands and these are all of them: `init`, `add`,
  `link`, `query`, `search`, `areas`, `anchors`, `edges`, `state`, `promote`,
  `validate`, `kinds`. Skills write the flags out at each call site, so there is
  no command to go and discover.
- `memory kinds` reports what nothing else does: every valid record kind and
  edge type, which record each state edge may point at, and the count at which
  `query` starts withholding.
- A query reports its match count before handing over records, and withholds them
  above that count. When it does, **narrow the query** — another `--about`, one
  `--kind` at a time — rather than raise the limit. `--fields` and `--body-lines`
  do not get under the threshold, because it counts what matched before any
  projection runs; they only change the price of the records that come back.
- `--dir` reaches another repository's log: it resolves whichever repository the
  path sits in, so `memory query --dir <another-repo> --kind adr,decision --current`
  answers from that log while this session stays where it is. Put `--repo-root`
  beside `--dir` on `anchors`, so the cited lines are read out of that working
  tree.
