# Where should the work on showing p4 of 12 in a line-edit happen? It changes one rule in the prose package. — Branch and worktree, selected by the operator

**Tags:** [decision]

The question, put through the selection interface:

> Where should the work on showing p4 of 12 in a line-edit happen? It changes one rule in the prose package.

The options:

- **Branch only** — Create implementation/line-edit-paragraph-count and switch this working tree to it. At the conclusion it switches back.
- **Branch and worktree** — Create implementation/worktree/line-edit-paragraph-count in a new folder beside this one.
- **The current branch** — Build on master, creating nothing. Nothing is kept separate.

The operator's answer: **Branch and worktree**
