# rcc was not refreshed because a file under Matters/ (the steps to have the insurance pay legal fees) has an uncommitted change, and a refresh can't run while a tracked file is changed. What should happen to rcc? — Skip rcc, selected by the operator

**Tags:** [decision]

The question, put through the selection interface:

> rcc was not refreshed because a file under Matters/ (the steps to have the insurance pay legal fees) has an uncommitted change, and a refresh can't run while a tracked file is changed. What should happen to rcc?

The options:

- **Skip rcc** — Don't refresh rcc now. It stays on the older foundation package until a later refresh.
- **Set aside and restore** — Stash that file's change, refresh rcc, then restore the change, still uncommitted. The file itself is never committed.

The operator's answer: **Skip rcc**
