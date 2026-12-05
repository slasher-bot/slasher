# Accept the plan? — Accept, selected by the operator

**Tags:** [decision]

The question, put through the selection interface:

> Accept the plan?
>
> 1. Start an implementation for i2, "Implementation — Completed list", on the branch implementation/completed-list, in this working tree. Commit its first record on master, which waits for your selection.
> 2. Write a migration record. It plans the change of a list's "## Done" section to "## Completed". This repository holds no list with a Done section, so only Slasher projects have lists to change.
> 3. Change the list rule. A list has a "## Completed" section, a printed list shows a Completed heading, and "/list complete <n>" replaces "/list done <n>".
> 4. Change the priorities rule to match. "/priority complete <n>" replaces "/priority done <n>".
> 5. Change the items rule and the foundation vocabulary, which name the Done section.
> 6. Change the list, priority, priorities, and ps commands, their help, and their command table rows.
> 7. Make install.sh change "## Done" to "## Completed" in each list in a project, with a test.
> 8. Compile, rebuild the plugin, and run the automated tests. Commit each step on the branch.
> 9. Conclude the implementation Completed, and conclude i2 Completed. The merge to master and the branch deletion wait for your selection.

The options:

- **Accept** — The agent makes the decisions and generates through.
- **Revise** — Say what to change. The agent revises the plan and shows it again.

The operator's answer: **Accept**
