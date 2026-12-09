# ai-kit shared procedures

Skills point at a section of this file from the step that uses it; read that
section when the step runs. Where a skill states its own rule for something these
sections leave open, the skill's rule governs.

## Shell discipline

- **Nothing says which shell this turn got.** Three shapes vary between shells: a
  variable assignment (`X=$(…)` included), `${braces}`, and a bare `<…>` that a
  shell may read as a redirect. A shell that refuses one of them refuses the
  whole block at parse time, with none of its lines run, while a shell that
  accepts it runs the block through.
- **No command captures another command's output**: no assignment, no command
  substitution of any shape. Every id or path that crosses from one command to
  the next is read off what the first one printed and pasted literally into the
  next, because a value you can read in the command is one you can see is wrong.
- Each command runs in its own shell, so nothing carries a value forward; a
  placeholder is substituted literally into every command that names it.
- A loop goes through `sh -c '…'`, because a `for` loop written bare is not
  something every shell parses.
- A bare `<…>` left unsubstituted fails loudly: the shell reads it as a redirect
  and refuses the line, with nothing run. Whether a given placeholder is quoted
  is set by each skill.
- Every `memory` command prints JSON on success and on failure alike, so judge a
  command by its exit code, not by the text it printed.

## Writing a batch

`memory add --batch <file>` appends every record in a JSONL file in one write.

- **Write the file with the file-writing tool, never with the shell**: no `echo`,
  no heredoc. A body with paragraphs in it is a JSON string the shell never sees,
  so there is no quoting to get wrong and none of the shapes above to meet.
- Name the file by its absolute path, pasted literally, in both the write and the
  command; a relative path resolves against whatever directory the shell stands
  in.
- One JSON object per line, carrying the fields `add`'s flags carry — `kind`,
  `title`, `body`, `slug`, `about`, `anchor` — plus an `edges` list of the edges
  that line's record takes part in:

  ```jsonl
  {"kind":"<kind>","title":"<title>","body":"<body>","about":["<area>"],"edges":[{"type":"<edge type>","to":"<an id already in the log>"}]}
  ```

- **Each edge names one endpoint by an id already in the log, and the line's own
  record is the other end.** `"to"` makes this line's record the edge's source;
  `"from"` makes it the target. `edges` is a list, so a line that takes several
  edges carries them in the same array, written in the order listed.
- **No edge can join two entries of the same batch**: neither has an id until the
  write stamps one (`tools/memory/internal/memory/batch.go`). A record that must
  point at another new record goes in after it, in a second file: the first
  command prints the id, and you paste it into the second file.
- **Every entry in one file lands in one write, or none does.** A line the tool
  refuses refuses the whole batch, names the line and the field, exits non-zero
  and leaves the log exactly as it was. What to do about a refusal is the
  skill's.
- `add --batch` prints `count`, the number of edges, and one row per record — id,
  kind, slug, title — and no bodies, which are in the file you wrote; the first
  row's id is at `.records[0].id`. A plain `memory add` prints the whole record,
  and its id is at `.record.id`.

## Finding a draft

A draft and the files beside it live at `<root>/.ai-kit/plans/<slug>/<file>`, or
at the legacy `<root>/plans/<slug>/<file>`, where drafts were written before they
moved and which is not migrated. `<file>` is `draft-objective.md` or
`manual-checks.md`.

- `<root>` is the `root` that `memory state` reports for the objective — the
  absolute working-tree root of the log it is listed from — pasted literally. A
  bare `memory state` lists only this repository's objectives; for one whose log
  is elsewhere, `memory state --id <objective-id> --all` reports its `root`. A
  relative path resolves against wherever the shell stands, finds nothing and
  reads as no draft.
- `<slug>` is the objective record's own `slug` field, not its `plan`, which
  names the tree; a slug derived from the title by hand can land one character
  off and find nothing.

Look in both locations, the new one first:

```bash
sh -c 'for p in <root>/.ai-kit/plans/<slug>/<file> <root>/plans/<slug>/<file>; do
  [ -f "$p" ] && { echo "$p"; exit 0; }
done; exit 1'
```

- **Exit 0** prints the first path that exists, absolute, so `.ai-kit/` wins
  when both do, because it holds the file last written.
- **Exit 1** means the file is in neither location.
- **Exit 2** is not an answer: a placeholder left unsubstituted is read as a
  redirect and refused as a syntax error —
  ``sh: -c: line 1: syntax error near unexpected token `<'`` — with nothing run,
  so a caller that reads anything but exit 1 as found takes an empty line for a
  path.
- It is not an `ls` over both paths, because `ls` exits 1 whenever either path is
  missing, so a file in exactly one location would come back printed and failed
  at once.
- The `sh -c` wrapper is there because a `for` loop is not something every shell
  parses.

## Resolving the target repository

Settle the repository once, as an absolute path, before anything has changed
directory:

```bash
git -C "<the path the user named, or the session's cwd>" rev-parse --show-toplevel
```

- **It is written bare**, with no assignment around it: an assignment of a
  command substitution is a shape a shell may refuse at parse time, and what the
  line is for is putting the path on stdout where you can read and copy it.
- **Empty output stops the skill.** `rev-parse` prints nothing when the path is
  missing or is not inside a git repository; say so and ask for the absolute path
  of the repository, rather than proceeding.
- **Never run a `memory` command with an empty `--dir`.** An empty `--dir` is not
  a refusal: the log falls back to the current directory, at exit 0, with nothing
  in the output saying which repository it was. Every command creates the location
  it resolves, so even a read leaves an `.ai-kit/` there. The not-a-repository
  refusal below never fires on the empty string, so the empty-output stop is the
  only guard.
- The skill names a placeholder for the path this prints (`<target-repo>`,
  `<loop-repo>`); it is not a variable anything sets. Substitute the absolute
  path literally into every command and every file path.
- **Leave that placeholder's brackets unquoted.** Left unsubstituted,
  `--dir <target-repo>` is a redirect, so the command fails non-zero and `memory`
  never runs, while `--dir "<target-repo>"` parses and runs, and `--dir "$TARGET"`
  becomes `--dir ""`, the silent fallback above. Which failure you get differs by
  shell and by where the placeholder falls in the line; the measured exits and
  messages are in the log.

Two flags carry the target, and each is written on every command that accepts
it:

- `--dir <target-repo>` resolves which log. `query`, `search`, `anchors`,
  `edges`, `add` and `link` accept it.
- `--repo-root <target-repo>` resolves which working tree anchors are relative to
  and read from. Only `anchors` and `add` accept it; `query` and `link` refuse it
  as an undefined flag.
- `--repo-root` defaults to the repository the log lives in, so on the same
  repository both look redundant; write both anyway, so the cross-repository case
  is the same command and neither value is resolved from where the shell stands.

Two measured behaviours of the directory `--dir` names:

- A directory not inside a git repository is refused: exit 1, `code: bad_scope`,
  "not inside a git repository". That is a stop: say the path is not a
  repository and ask for the right one, rather than retrying from somewhere else.
- A git repository with no log yet answers `count: 0` at exit 0, and creates
  `<repo>/.ai-kit/` with a `.gitignore` that keeps it out of `git status`, and
  nothing else. The directory therefore says nothing about whether anything was
  ever written there.

### Reading sentrii for a trii repository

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

## The memory log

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
