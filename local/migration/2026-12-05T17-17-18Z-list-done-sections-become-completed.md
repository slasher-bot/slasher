# A list's Done section becomes Completed

This migration changes the `## Done` section of each list to `## Completed`, in this repository and in each Slasher project. It serves the implementation `2026-12-05T17-16-58Z-completed-list`, which carries out the work item `2026-12-05T05-39-40Z-action-lists-have-a-completed-list-not-a-done-list`. That item settles that a list holds its finished entries in a Completed section, and that lists already written are changed by a migration.

## Source and destination

- **This repository:** no item tagged `[list]` holds a `## Done` section, so nothing here changes.
- **Slasher projects:** `install.sh` changes the `## Done` heading to `## Completed` in each item tagged `[list]`, on install and on refresh. Only the heading line changes. An item that is not tagged `[list]` is not touched.
- **Left as written:** every log entry, work session record, and progression record that names the Done section or `/list done`.

## Increments

1. The list rule, the priorities rule, the items rule, and the `foundation` vocabulary name the Completed section, and `/list complete` and `/priority complete` in place of `/list done` and `/priority done`.
2. The list, priority, priorities, and ps commands, their help, and their command table rows match the rules.
3. `install.sh` changes a list's `## Done` heading to `## Completed`, with a test.

## What is true in between

Until a Slasher project's packages are refreshed, its lists keep their `## Done` sections, and its rules name Done. After the refresh, the installer changes the headings in the same run that brings the new rules. No content is duplicated or unavailable.
## What happened

1. The list rule, the priorities rule, the items rule, and the `foundation` vocabulary name the Completed section, and `/list complete` and `/priority complete`.
2. The commands, their help, their command table rows, and the root `README.md`'s `/list` row match the rules.
3. `install.sh` changes a list's `## Done` heading to `## Completed`, tested by `install-list-completed.sh`.
4. No list in this repository needed to change.

---

Authored by Scott Bellware on Sat Dec 5 2026 at 09:17:18 PT
Changed by Scott Bellware on Sat Dec 5 2026 at 09:21:25 PT
