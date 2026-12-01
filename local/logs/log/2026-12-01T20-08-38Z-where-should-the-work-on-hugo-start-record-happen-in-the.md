# Where should the work on /hugo start [<record>] happen in the slasher-hugo repository? It adds a rule and the command's entries. — Branch and worktree, selected by the operator

**Tags:** [decision]

The question, put through the selection interface:

> Where should the work on /hugo start [<record>] happen in the slasher-hugo repository? It adds a rule and the command's entries.

The options:

- **Branch only** — Create implementation/hugo-start in slasher-hugo and switch it there. At the conclusion it switches back to master.
- **Branch and worktree** — Create implementation/worktree/hugo-start in a new folder, ../slasher-hugo-implementation-worktree-hugo-start.
- **The current branch** — Build on slasher-hugo's master, creating nothing. Nothing is kept separate.

The operator's answer: **Branch and worktree**
