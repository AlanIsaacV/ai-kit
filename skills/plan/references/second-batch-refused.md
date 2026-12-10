# The second batch refused

Read by `plan` at step 7 when the second `memory add --batch` command, the one
for `records.jsonl`, exits 1.

What the split does cost is one state that could not happen before. **A refusal of
the second command leaves the objective on disk carrying none of its assumptions,
questions or decisions.** That is visible rather than silent — the refusal names
the line and the field, and the objective is there to be queried with nothing under
it — and it is repaired by fixing that line and running **only the second command**
again. Do not re-run the first. The objective is already in the log, an append-only
log cannot take a duplicate back, and a second objective line would coin a second
id that the records pointing at the first one do not name.
