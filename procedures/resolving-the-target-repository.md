# Resolving the target repository

Where a skill states its own rule for something this file leaves open, the skill's rule governs.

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
