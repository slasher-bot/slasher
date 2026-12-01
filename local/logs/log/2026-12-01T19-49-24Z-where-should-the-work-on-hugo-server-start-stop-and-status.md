# Where should the work on /hugo server start, stop, and status happen in the slasher-hugo repository? — Branch and worktree, selected by the operator

**Tags:** [decision]

The question, put through the selection interface:

> Where should the work on /hugo server start, stop, and status happen in the slasher-hugo repository?

The options:

- **Branch only** — Create implementation/hugo-server in slasher-hugo and switch it there. At the conclusion it switches back to master.
- **Branch and worktree** — Create implementation/worktree/hugo-server in a new folder, ../slasher-hugo-implementation-worktree-hugo-server.
- **The current branch** — Build on slasher-hugo's master, creating nothing. Nothing is kept separate.

The operator's answer: **Branch and worktree**
