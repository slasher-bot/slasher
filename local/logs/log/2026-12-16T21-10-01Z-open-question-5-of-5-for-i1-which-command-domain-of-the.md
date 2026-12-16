# Open question 5 of 5 for i1: which command domain of the Slasher help holds `/instructions`, `/instruct`, and `/ir`? That decides which help command prints their help and where their command-table row sits. — ITEMS domain, selected by the operator

**Tags:** [decision]

The question, put through the selection interface:

> Open question 5 of 5 for i1: which command domain of the Slasher help holds `/instructions`, `/instruct`, and `/ir`? That decides which help command prints their help and where their command-table row sits.

The options:

- **Its own domain** — An INSTRUCTIONS domain, with `/instructions help` printing it and its own row in the command table.
- **ITEMS domain** — Listed with the item commands, since an instruction item is an item. `/item help` prints it.
- **PROCESS domain** — Listed with `/next` and `/ready?`, since it moves the work along. `/process help` prints it, and `/instructions help` says it takes no help.

The operator's answer: **ITEMS domain**
