# Where is i1, instruction items, built? — Branch and worktree, selected by the operator

**Tags:** [decision]

The question, put through the selection interface:

> Where is i1, instruction items, built?

The options:

- **Branch only** — Create the branch implementation/instruction-items and switch this working tree to it. At the conclusion this working tree switches back.
- **Branch and worktree** — Create the branch as implementation/worktree/instruction-items and check it out in a new worktree: a second working directory at ../slasher-implementation-worktree-instruction-items. This working tree stays on master.
- **The current branch** — Build it where the working tree already is, on master, creating nothing. There is no branch to switch back to and nothing to merge.

The operator's answer: **Branch and worktree**
