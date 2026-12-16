# Starting i1, "A brainstorm line is answered with the record and how to end", as an implementation on the branch implementation/brainstorm-line-answer. Where is it built? — Branch only, selected by the operator

**Tags:** [decision]

The question, put through the selection interface:

> Starting i1, "A brainstorm line is answered with the record and how to end", as an implementation on the branch implementation/brainstorm-line-answer. Where is it built?

The options:

- **Branch only** — Create the branch implementation/brainstorm-line-answer and switch this working tree to it. At the conclusion this working tree switches back.
- **Branch and worktree** — Create the branch as implementation/worktree/brainstorm-line-answer in a new worktree at /Users/sbellware/projects/slasher/slasher-implementation-worktree-brainstorm-line-answer. This working tree stays on master.
- **The current branch** — Build it on master, creating nothing. There is no branch to switch back to and nothing to merge.

The operator's answer: **Branch only**
