# A foundation rule says only a domain's help command takes help. Any other command in the domain, as /commit, says it takes none and names /push help. Giving /commit a help that prints the PUSH help is an exception to that rule. How far does it reach? — /commit and /c, selected by the operator

**Tags:** [decision]

The question, put through the selection interface:

> A foundation rule says only a domain's help command takes help. Any other command in the domain, as /commit, says it takes none and names /push help. Giving /commit a help that prints the PUSH help is an exception to that rule. How far does it reach?

The options:

- **/commit and /c** — /commit help and /c help print the PUSH help. The foundation rule names that exception. /commit-and-push still takes no help.
- **The PUSH domain** — /commit, /c, /commit-and-push, and /cp each print the PUSH help on help. The foundation rule names the exception for the PUSH domain.
- **Every command** — Every command in any domain prints its domain's help on help. The foundation rule changes: no command says it takes no help.

The operator's answer: **/commit and /c**
