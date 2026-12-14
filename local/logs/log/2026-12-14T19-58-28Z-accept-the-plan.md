# Accept the plan? — Revise, selected by the operator

**Tags:** [decision]

The question, put through the selection interface:

> Accept the plan?
>
> 1. Write the implementation record Active and its log entry on master. Make i1 Progression, with its log entry. Commit them.
> 2. Create the branch implementation/worktree/progressions-to-implementations in a worktree beside this repository.
> 3. Write a migration record. It states the source, the destination, the increments, and what holds in between.
> 4. Name the term. An implementation is a bounded piece of work on its own branch, carried to a declared end. Its file is an implementation record, in slasher/local/implementations/. An item whose work an implementation carries takes the state Implementation.
> 5. Fold the [progression] kind into [implementation]. The kinds are feature, experiment, content, and implementation. The title "Progression —" becomes "Implementation —", and the branch progression/ becomes implementation/.
> 6. Keep "implementation" for the code that satisfies a test, and keep the implementation hinge. Replace the vocabulary substitution with implementation for "progression". Add a finer distinction for the two senses.
> 7. Make /implementation and /implementations the commands, with /progression and /progressions as their aliases. The /current heading becomes "Implementations (features, experiments, content)". The ordinal prefix p stays, because i names an item.
> 8. Write the install.sh tests first. Then add a migration that moves progressions/ to implementations/ and conforms the mechanical forms: paths, State lines, the Progression branch line, an item's Progression line, and the kind in titles and tags. Suspend the earlier migration that moves implementations/ to progressions/, because it would undo the new one.
> 9. Rename the scripts that say progression, such as current-progression.sh. Change every script that reads progressions/, and update their tests.
> 10. Rename each rule whose name says progression, with a History line. Change the rules, the vocabularies, the skills, the help, the command table, and the README where it names a command or a directory.
> 11. Conform this repository's records with the same mechanical forms. Leave their prose and their file names as written.
> 12. Add a Compression line to each changed rule. Compile, and run the automated tests. Commit each step on the branch.
> 13. Conclude the implementation Completed, and conclude i1. The merge to master and the branch deletion wait for your selection.

The options:

- **Accept** — The agent makes the decisions and generates through.
- **Revise** — Say what to change. The agent revises the plan and shows it again.

The operator's answer: **Revise**
