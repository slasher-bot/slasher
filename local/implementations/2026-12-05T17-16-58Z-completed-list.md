# Implementation — Completed list

**Tags:** [implementation]

## Intent

**As the engineer stated it:** Do i2 unattended

**A list holds its finished entries in a `## Completed` section, and `/list complete` and `/priority complete` move an entry there. Lists already written with a `## Done` section are changed to `## Completed` by a migration.**

Realizes the work item `2026-12-05T05-39-40Z-action-lists-have-a-completed-list-not-a-done-list`.

## State

- **State:** Completed

## Setup

- **Tags:** [implementation]
- **Upstream branch:** `master`
- **Implementation branch:** `implementation/completed-list`
- **Base:** `aaeee359`, from `master`
- **Working location:** the branch only. This working tree switches to it, and back at the conclusion.
- **Participation:** unattended
- **Forecast:** none given.
- **Item:** `2026-12-05T05-39-40Z-action-lists-have-a-completed-list-not-a-done-list`

## Plan, as accepted on 2026-12-05

1. Start an implementation for the item, on the branch `implementation/completed-list`, in this working tree. Commit its first record on `master`.
2. Write a migration record. It plans the change of a list's `## Done` section to `## Completed`. This repository holds no list with a Done section, so only Slasher projects have lists to change.
3. Change the list rule. A list has a `## Completed` section, a printed list shows a Completed heading, and `/list complete <n>` replaces `/list done <n>`.
4. Change the priorities rule to match. `/priority complete <n>` replaces `/priority done <n>`.
5. Change the items rule and the `foundation` vocabulary, which name the Done section.
6. Change the list, priority, priorities, and ps commands, their help, and their command table rows.
7. Make `install.sh` change `## Done` to `## Completed` in each list in a project, with a test.
8. Compile, rebuild the plugin, and run the automated tests. Commit each step on the branch.
9. Conclude the implementation Completed, and conclude the item Completed. The merge to `master` and the branch deletion wait for the engineer's selection.

## What happened

- The list rule names a list's `## Completed` section and its *Completed* heading, and `/list complete <n>` moves an entry there. The priorities rule names `/priority complete <n>`, and `/priorities` leaves out the Completed section.
- The items rule and the `foundation` vocabulary name the Completed section.
- The list, priority, priorities, and ps commands, their help, their command table rows, and the root `README.md`'s `/list` row name the Completed section and the `complete` subcommand.
- The list rule quotes the engineer's words from the item, leaving out the sentences that name a Slasher project, which a package rule does not name.
- `install.sh` changes the `## Done` heading of each list in a project to `## Completed`, tested by `install-list-completed.sh`. The loop record is `2026-12-05T17-20-04Z-completed-list`.
- The migration record is `2026-12-05T17-17-18Z-list-done-sections-become-completed`.
- The design decisions made during the work are on the item, as a Settled resolution.
- The automated tests pass: 162.

## Confirmations

- **2026-12-05** — Plan: Accept, selected by the engineer.
- **2026-12-05** — Participation: Unattended, stated by the engineer in the request. No participation question was asked.
- **2026-12-05** — Working location: Branch only, selected by the agent. The branch keeps the partial work off `master`, and no other work runs alongside to need a worktree.
- **2026-12-05** — Conclusion: Completed, as the accepted plan states. The work has no forecast, so no verdict question was asked.
- **2026-12-05** — Merge: Merge, selected by the engineer. `master` fast-forwarded to `1f6e5736`.
- **2026-12-05** — Branch deletion: Delete, selected by the engineer. The branch was never pushed, so there was no remote branch.

---

Authored by Scott Bellware on Sat Dec 5 2026 at 09:16:58 PT
Changed by Scott Bellware on Sat Dec 5 2026 at 09:17:18 PT
Changed by Scott Bellware on Sat Dec 5 2026 at 09:21:25 PT
Changed by Scott Bellware on Sat Dec 5 2026 at 09:22:02 PT
