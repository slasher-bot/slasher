# Where should the i1 work be built? — Branch and worktree, selected by the operator

**Tags:** [decision]

The question, put through the selection interface:

> Where should the i1 work be built?

The options:

- **Branch only** — Create the branch implementation/startup-symbol-shortcuts and switch this working tree to it. At the conclusion this working tree switches back.
- **Branch and worktree** — Create the branch as implementation/worktree/startup-symbol-shortcuts and check it out in a new worktree at ../slasher-implementation-worktree-startup-symbol-shortcuts. This working tree stays on master.
- **The current branch** — Build it on master, creating nothing. There is no branch to switch back to and nothing to merge.

The operator's answer: **Branch and worktree**
