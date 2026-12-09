# The external wall

Read by `work` at step 5, when a part comes back `blocked` or `partial` on an
external wall — a credential, an upstream decision, someone else's release. This
thread writes the question and the `blocked` edge itself.

When the wall is external — a credential, an upstream decision, someone else's
release — record what is being waited on, as a question deriving from the
objective, and say so on the objective. A question with no `derives_from` edge to
the objective never shows in its `open_records`, and `add`'s flags draw no edge,
so the question goes in as a one-line batch, written as
`references/procedures/writing-a-batch.md` says, at
`<root>/.ai-kit/plans/<objective-slug>/wall-<UTC timestamp>.jsonl` — a new name
every time:

```jsonl
{"kind":"open-question","title":"<what is being waited on>","about":["<area>"],"edges":[{"type":"derives_from","to":"<objective-id>"}]}
```

```bash
memory add --plan <tree-slug> --batch <root>/.ai-kit/plans/<objective-slug>/wall-<UTC timestamp>.jsonl
```

A batch prints the ids it wrote rather than the whole record, so the question's
id is at `.records[0].id`:

```bash
memory link --type blocked --from <objective-id> \
  --to <the id the batch above printed, at .records[0].id, pasted literally>
```

`blocked` points at the `open-question` or the `decision` that says what the
wait is; being held up by your own open child needs no edge, because that is
read off the tree.
