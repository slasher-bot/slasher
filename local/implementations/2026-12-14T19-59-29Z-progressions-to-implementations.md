# Implementation — Progressions are renamed implementations

**Tags:** [implementation]

## Intent

**As the operator stated it:** Rename progressions to implementations

**An implementation is a bounded piece of work on its own branch, carried to a declared end, and its file is an implementation record in `slasher/local/implementations/`.** The word *progression* leaves the commands, the rules, the vocabularies, the scripts, and the mechanical forms of the records.

Realizes the work item `2026-12-14T19-55-36Z-rename-progressions-to-implementations`.

## State

- **State:** Completed

## Setup

- **Tags:** [implementation]
- **Upstream branch:** `master`
- **Implementation branch:** `implementation/worktree/progressions-to-implementations`
- **Base:** `447b6c86`, from `master`, the commit holding this record as first written
- **Working location:** branch and worktree, at `../slasher-implementation-worktree-progressions-to-implementations`. The main working tree stays on `master`.
- **Participation:** unattended
- **Forecast:** none given.
- **Item:** `2026-12-14T19-55-36Z-rename-progressions-to-implementations`

## Plan, as accepted on 2026-12-14

1. Write the implementation record Active and its log entry on master. Make i1 Progression, with its log entry. Commit them.
2. Create the branch implementation/worktree/progressions-to-implementations in a worktree beside this repository.
3. Write a migration record. It states the source, the destination, the increments, and what holds in between.
4. Name the term. An implementation is a bounded piece of work on its own branch, carried to a declared end. Its file is an implementation record, in slasher/local/implementations/. An item whose work an implementation carries takes the state Implementation.
5. Fold the [progression] kind into [implementation]. The kinds are feature, experiment, content, and implementation. The title "Progression —" becomes "Implementation —", and the branch progression/ becomes implementation/.
6. Keep "implementation" for the code that satisfies a test, and keep the implementation hinge. Replace the vocabulary substitution with implementation for "progression". Add a finer distinction for the two senses.
7. Make /implementation and /implementations the commands. Remove /progression and /progressions. The /current heading becomes "Implementations (features, experiments, content)". The ordinal prefix p stays, because i names an item.
8. Write the install.sh tests first. Then add a migration that moves progressions/ to implementations/ and conforms the mechanical forms: paths, State lines, the Progression branch line, an item's Progression line, and the kind in titles and tags. Suspend the earlier migration that moves implementations/ to progressions/, because it would undo the new one.
9. Rename the scripts that say progression, such as current-progression.sh. Change every script that reads progressions/, and update their tests.
10. Rename each rule whose name says progression, with a History line. Change the rules, the vocabularies, the skills, the help, the command table, and the README where it names a command or a directory.
11. Conform this repository's records with the same mechanical forms. Leave their prose and their file names as written.
12. Add a Compression line to each changed rule. Compile, and run the automated tests. Commit each step on the branch.
13. Conclude the implementation Completed, and conclude i1. The merge to master and the branch deletion wait for the operator's selection.

## What happened

- `install.sh` gains `migrate_implementations`. In a Slasher project it moves `progressions/` to `implementations/`, and conforms the mechanical forms: the paths, the branch line, an item's state line and `Progression:` line, the `Progression —` title, and the `[progression]` tag. Six tests cover it. `migrate_progressions` and its tests are removed, since it would move `implementations/` back.
- The status line script is `current-implementation.sh`, and reads `implementations/` and the `Implementation branch:` line.
- Five rules are renamed, each with a History line: an-implementation-runs-on-a-branch-to-a-declared-end, the-implementations-directory-holds-one-record-per-implementation, implementation-status-reports-its-phases-its-state-what-exists-and-what-is-left, content-is-an-implementation-without-the-steps-that-serve-only-code, and a-log-entry-is-written-for-an-implementation-record-and-the-concluding-entry-depends-on-whether-the-work-merged.
- The `[progression]` kind is folded into `[implementation]`. The kinds are feature, experiment, content, and implementation.
- `/implementation` and `/implementations` are the commands, and `/progression` and `/progressions` are removed.
- The `foundation` vocabulary gives *implementation* for "progression", and a finer distinction for the word's two senses.
- The rules, skills, help, command table, and README say *implementation*. Text quoted as the operator's words keeps *progression*.
- This repository's records are conformed with the mechanical forms, in 228 records. Records about the two renames keep their paths, since they discuss both names. The migration record is `2026-12-14T20-04-50Z-progression-becomes-implementation`.

## Confirmations

- **2026-12-14** — Working location: Branch and worktree, selected by the operator.
- **2026-12-14** — Participation: Unattended, selected by the operator. Agent's confidence 45%, risk of redo 55%, It'll work 75%, Your approval 45%, attended confidence 80%. The warning was shown, and Attended was recommended.
- **2026-12-14** — Plan: Revise, selected by the operator: remove the progression commands, rather than keep them as aliases.
- **2026-12-14** — Plan: Accept, selected by the operator.
- **2026-12-14** — Conclusion: Completed, as the accepted plan states. The work has no forecast, so no verdict question was asked.
- **2026-12-14** — Merge: Merge, selected by the operator. `master` fast-forwarded to `324c0a67`.
- **2026-12-14** — Branch deletion: Keep, selected by the operator. The branch and its worktree are kept.

---

Authored by Scott Bellware on Mon Dec 14 2026 at 11:59:29 PT
Changed by Scott Bellware on Mon Dec 14 2026 at 12:06:48 PT
Changed by Scott Bellware on Mon Dec 14 2026 at 12:14:52 PT
