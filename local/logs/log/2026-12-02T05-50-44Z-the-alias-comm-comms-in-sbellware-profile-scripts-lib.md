# The alias comm='comms' in sbellware-profile-scripts/lib/communications opens Gmail, X, and Facebook whenever the agent runs the Unix comm command, as it does after a fetch. How should it be fixed? — Remove the comm alias, selected by the operator

**Tags:** [decision]

The question, put through the selection interface:

> The alias comm='comms' in sbellware-profile-scripts/lib/communications opens Gmail, X, and Facebook whenever the agent runs the Unix comm command, as it does after a fetch. How should it be fixed?

The options:

- **Remove the comm alias** — Delete line 3 of lib/communications. comms and coms keep working, and comm is the Unix command again.
- **Keep the alias** — Change the email rule to compare files without comm. Other uses of comm still open the pages.

The operator's answer: **Remove the comm alias**
