# Where should the work on /. becoming the shortcut of /recent happen? It changes only the foundation package in this repository. — Branch and worktree, selected by the operator

**Tags:** [decision]

The question, put through the selection interface:

> Where should the work on /. becoming the shortcut of /recent happen? It changes only the foundation package in this repository.

The options:

- **Branch only** — Create implementation/dot-shortcut-of-recent and switch this working tree to it. At the conclusion it switches back.
- **Branch and worktree** — Create implementation/worktree/dot-shortcut-of-recent in a new folder beside this one.
- **The current branch** — Build on master, creating nothing. Nothing is kept separate.

The operator's answer: **Branch and worktree**
