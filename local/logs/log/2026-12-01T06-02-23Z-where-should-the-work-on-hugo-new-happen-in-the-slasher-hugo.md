# Where should the work on /hugo new happen in the slasher-hugo repository? It branches from slasher-hugo's master. — Branch only, selected by the operator

**Tags:** [decision]

The question, put through the selection interface:

> Where should the work on /hugo new happen in the slasher-hugo repository? It branches from slasher-hugo's master.

The options:

- **Branch only** — Create implementation/hugo-new in slasher-hugo and switch it there. At the conclusion it switches back.
- **Branch and worktree** — Create implementation/worktree/hugo-new in a new folder, ../slasher-hugo-implementation-worktree-hugo-new.
- **The current branch** — Build on implementation/hugo-package, creating nothing. Nothing is kept separate.

The operator's answer: **Branch only**
