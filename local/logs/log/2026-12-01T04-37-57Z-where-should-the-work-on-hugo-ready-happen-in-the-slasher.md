# Where should the work on /hugo ready happen in the slasher-hugo repository? It branches from implementation/hugo-package, which has the shortcuts commit that slasher-hugo's master lacks. — Branch only, selected by the operator

**Tags:** [decision]

The question, put through the selection interface:

> Where should the work on /hugo ready happen in the slasher-hugo repository? It branches from implementation/hugo-package, which has the shortcuts commit that slasher-hugo's master lacks.

The options:

- **Branch only** — Create implementation/hugo-ready in slasher-hugo and switch it there. At the conclusion it switches back.
- **Branch and worktree** — Create implementation/worktree/hugo-ready in a new folder, ../slasher-hugo-implementation-worktree-hugo-ready.
- **The current branch** — Build on implementation/hugo-package, creating nothing. Nothing is kept separate.

The operator's answer: **Branch only**
