# Writing a batch

Where a skill states its own rule for something this file leaves open, the skill's rule governs.

`memory add --batch <file>` appends every record in a JSONL file in one write.

- **Write the file with the file-writing tool, never with the shell**: no `echo`,
  no heredoc. A body with paragraphs in it is a JSON string the shell never sees,
  so there is no quoting to get wrong and none of the shapes above
  (shell-discipline.md) to meet.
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
