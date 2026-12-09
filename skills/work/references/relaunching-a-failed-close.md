# Relaunching a failed close

Read by `work` at step 9, under **Confirm the close landed, do not trust the
report**, when the objective's `state` shows the close did not land.

- It still reads `approved_for_execution`, or anything else from before the
  close — including `blocked` or `verified` when that is not the state you asked for:
  **the close did not land.** The objective is open whatever the report
  said. Say so to the user in one line, show the subagent's `failures`, and
  relaunch `record` with the same handover — `missing` naming exactly what did
  not land, with the id of the open-question that is the wall when the missing
  edge is `blocked`, and `existing_closing_record` carrying the closing record's id when
  one already exists, so nothing is written twice. Do not write the edge from
  this thread. Do not report the objective closed, and do not move to step 10 as
  though it were. A second failure is a stop: bring it to the user with the CLI's
  own error, because an objective that reads closed in the conversation and open
  in the log is the one failure this check exists to catch.
