# Shell discipline

Where a skill states its own rule for something this file leaves open, the skill's rule governs.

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
