# A README that already exists

Read by `bootstrap` at step 6 when step 1 printed `readme-exists`, and at step 8
for what the commands check covers on that path.

## Regenerating the one section that enumerates surfaces — step 6

The section that lists a repository's surfaces is the section that goes stale the
moment a surface is added, and nothing automates it. That single section is what
this step regenerates, and — apart from the one case below, where a README
enumerates no surfaces at all and the user agrees to a new section — it is the
only thing in an existing README this skill touches.

**Find it by matching against the inventory, never by heading name.** Read the
existing README's sections and score each one by how many of the inventory's
surface rows its lines name. The section that names most of them is the one — a
section naming three or more of them, where no other section names as many, is
the ordinary signal. It may be called `## Parts`, `## Layout`, `## Structure`,
`## Repository layout`, `## Packages`, `## What is in here`, or nothing at all —
it may be a fenced block under a heading about something else. **The procedure
does not require the heading to be called anything in particular**, because a
fixed heading name is exactly how a tool ends up regenerating nothing on a
repository that named its sections differently.

Two outcomes that are not "the section":

- **No section names the surfaces.** Then this README does not enumerate them and
  there is nothing to regenerate. Say so, offer to add one as a new section, and
  write it only if the user agrees — that is a new section in their file and it
  needs the same agreement as a new file.
- **Two sections score alike.** Say which two and ask. Guessing here rewrites the
  wrong half of somebody's README.

Then regenerate **that section's content and nothing else**:

- The heading stays exactly as it is, spelling and level included.
- The prose before and after the section stays exactly as it is, including the
  paragraphs that reference what the section used to say. If the regenerated
  content genuinely makes one of those paragraphs false, name it to the user in
  one line rather than editing it — hard rule 8 holds, and a prose paragraph
  somebody wrote is theirs to change.
- The section's existing format is preserved: a fenced two-column block stays a
  fenced two-column block, a bullet list stays a bullet list, a table stays a
  table. You are replacing rows, not restyling.
- Rows already there that still match the inventory keep their existing wording.
  Rewording a line that was already right produces a diff nobody can review.

Show the replacement as a diff of that section — before and after — in step 9,
and write it only on agreement. A section regenerated inside a file the skill did
not author is the change with the highest chance of destroying something, and the
user seeing the two versions side by side is the only real check on it.


## What the commands check covers — step 8

**On the step 6 path the check covers the regenerated section and nothing else.**
The rest of that README is somebody else's writing, hard rule 8 says it is not
audited, and a command sitting in a quickstart this run never touched is outside
what this run is answering for. Checking it anyway would make this step exactly
the automatic doc-vs-code audit the last paragraph of this step says was
rejected — the only difference being that a human happened to start it. If one of
those unchecked commands is visibly wrong, hard rule 11 applies: name it in one
line and leave the next move to the user.
