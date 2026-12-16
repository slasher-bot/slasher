# Starting i2, "The ready? command", as an implementation on the branch implementation/ready-command. Where is it built? — Branch and worktree, selected by the operator

**Tags:** [decision]

The question, put through the selection interface:

> Starting i2, "The ready? command", as an implementation on the branch implementation/ready-command. Where is it built?

The options:

- **Branch only** — Create the branch implementation/ready-command and switch this working tree to it. At the conclusion this working tree switches back.
- **Branch and worktree** — Create the branch as implementation/worktree/ready-command in a new worktree at /Users/sbellware/projects/slasher/slasher-implementation-worktree-ready-command. This working tree stays on master.
- **The current branch** — Build it on master, creating nothing. There is no branch to switch back to and nothing to merge.

The operator's answer: **Branch and worktree**
