# How should /hugo stop find the server? The pkill command the agent used before ends every "hugo server" process on the machine, including a server another project started. A saved process ID ends only the server this project's /hugo start launched. — Saved process ID, selected by the operator

**Tags:** [decision]

The question, put through the selection interface:

> How should /hugo stop find the server? The pkill command the agent used before ends every "hugo server" process on the machine, including a server another project started. A saved process ID ends only the server this project's /hugo start launched.

The options:

- **pkill by name** — stop runs pkill -f "hugo server", then checks with pgrep that none is left.
- **Saved process ID** — start saves the server's process ID in the local directory, and stop ends that process.

The operator's answer: **Saved process ID**
