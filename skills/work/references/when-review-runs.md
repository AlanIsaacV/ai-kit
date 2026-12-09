# When review runs

Read by `work` at step 7, once the user takes the offer of a review or asks for
one: when it runs relative to verification and its fixes, and how it runs.

Review runs once verification's result is in **and any fix that came out of it
has landed** — a review of code that has since changed is a review of code that
no longer exists, and every finding then has to be re-checked against the file as
it is now, which costs more than the review bought. If the user asks for it
earlier, say that in one line and run it after. Fixes are decided in step 8's
triage, which is also where findings go, so say where late ones land or the two
instructions wait on each other: **when verification produced fixes, review runs
after they land and its findings come back to a second triage round** — the same
step 8 over the new material, not a new step. When there was nothing to fix,
review runs as soon as the offer is answered and its findings join the first
round. A second round is the ordinary shape of a turn that had both a fix and a
review, not a sign something went wrong; the alternatives are the two failures
this rule prevents — reviewing code that is about to change, or finding something
real with no round left to put it in.

#### When it does run

When the change is one no single context saw whole, split the review along the
parts step 5 drew: those file sets are disjoint by construction — that is what
made them parts — so there is nothing here to recompute. Launch them the way step
5's **Launch the parts** paragraph says.

```
objective_draft: <absolute path to draft-objective.md>
repo_root: <absolute path>
changed_files: <the union across every part step 5 launched, plus whatever the fixes after verification touched>
scope: <the files this part reports findings on — omit when the review runs over the whole change>
```

`scope` bounds what a part reports on and never what it may read, which is why
every part gets the full changed-file list beside it: deciding whether something
in its own region duplicates what the change added somewhere else means opening
files it will not report on. Say out loud what the split costs — duplication
between two parts of the same change is the finding nobody holding one region can
see, and it is the most expensive kind a review produces. That cost is accepted
rather than covered, since there is no extra whole-diff pass behind these parts to
catch it, so when the review was split, name it to the user instead of handing
over a result that reads as complete.

The parts' findings concatenate with the part each came from still attached, and
that concatenation is the one `review_result` step 9 receives — not the first
part's answer passed through, and not a list with the provenance flattened out of
it. Where two parts raised the same thing from different sides of the change, that
is **one** finding carrying both: triage it once and say it was seen twice,
because reaching two regions says something about how far it goes and that is
signal rather than noise. A part that came back with nothing is reporting nothing
— that region's result, not a gap for another part's findings to be spread over.
What comes back is findings and nothing else; they join step 8's triage on the
same terms as verification's risks, and **an empty findings list is a real
result** — the review saying it found nothing, not the review failing to run.
