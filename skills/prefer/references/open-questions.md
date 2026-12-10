# Open questions

Read by `prefer` at step 5 when what the user settled leaves something unknown:
the first part when a preference stops being true and nothing replaces it, the
second when nobody could answer a probe, the third when nobody could say what
kind of thing this repository is.

## When a preference stops being true and nothing replaces it

`supersedes` needs two endpoints and there is only one. This skill has no good
answer for that case and does not fake one: **it writes no edge, the old record
stays live, and the situation is recorded as what it is.**

```bash
env -u AI_KIT_PLAN memory add --kind open-question \
  --title "<the preference, named> was reported as no longer true, and nothing replaced it" \
  --body "The user said this preference no longer holds but did not name a
successor. It is still returned by --current, because supersedes needs a record to
point at. What replaces it is unsettled." \
  --about <the same area>
```

Say that out loud in the same turn, because it is the one outcome the user would
otherwise discover by reading a stale preference next month.

## The probes nobody could answer

An area the user could not settle — they inherited the repository, the person who
chose is gone — is an `open-question`, not a guessed preference:

```bash
env -u AI_KIT_PLAN memory add --kind open-question \
  --title "<the question, as it was asked>" \
  --body "Asked during a prefer run; nobody in the conversation knew why this
choice was made." \
  --about <area>
```

An invented rationale is the worst possible content for this log: it is
indistinguishable from a recorded one and nothing will ever check it.

## When nobody could say what kind of thing this repository is

Same shape, and it is written *before* the preferences of that run, because it is
what explains why they have no facet:

```bash
env -u AI_KIT_PLAN memory add --kind open-question \
  --title "What kind of service this repository is was not settled" \
  --body "The explore pass could not read it off the entrypoints and nobody in the
conversation named one, so the preferences recorded in this run carry no
service/<kind>/ facet and do not appear in any count taken by kind of service.
Naming it later is a facet on the next preference written here, not an edit to
these." \
  --about <the area most of the run touched>
```

The last sentence is the part that matters to whoever reads it: the log is
append-only, so a facet that was missing is missing on those records permanently.
What a later run can do is carry the facet forward, and what it must not do is
assume the silence meant nothing was asked.
