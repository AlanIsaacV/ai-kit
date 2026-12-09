# Finding a draft

Where a skill states its own rule for something this file leaves open, the skill's rule governs.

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
