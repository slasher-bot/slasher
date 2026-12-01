# Where should the work on /clarify and its /? shortcut happen? It changes the language and foundation packages in this repository. — Branch and worktree, selected by the operator

**Tags:** [decision]

The question, put through the selection interface:

> Where should the work on /clarify and its /? shortcut happen? It changes the language and foundation packages in this repository.

The options:

- **Branch only** — Create implementation/clarify and switch this working tree to it. At the conclusion it switches back.
- **Branch and worktree** — Create implementation/worktree/clarify in a new folder, ../slasher-implementation-worktree-clarify.
- **The current branch** — Build on master, creating nothing. Nothing is kept separate.

The operator's answer: **Branch and worktree**
