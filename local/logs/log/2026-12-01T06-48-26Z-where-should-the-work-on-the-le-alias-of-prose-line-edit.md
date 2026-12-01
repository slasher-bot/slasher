# Where should the work on the /le alias of /prose line-edit happen? It changes the prose package. — Branch and worktree, selected by the operator

**Tags:** [decision]

The question, put through the selection interface:

> Where should the work on the /le alias of /prose line-edit happen? It changes the prose package.

The options:

- **Branch only** — Create implementation/le-alias and switch this working tree to it. At the conclusion it switches back.
- **Branch and worktree** — Create implementation/worktree/le-alias in a new folder, ../slasher-implementation-worktree-le-alias.
- **The current branch** — Build on master, creating nothing. Nothing is kept separate.

The operator's answer: **Branch and worktree**
