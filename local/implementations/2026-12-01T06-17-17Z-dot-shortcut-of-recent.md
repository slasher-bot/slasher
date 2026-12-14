# Implementation — The dot shortcut of recent

**Tags:** [implementation]

## Intent

**As the engineer stated it:** Do i3 unattended

**`/.` becomes the shortcut alias of `/recent`, what `/?` does now.**

Realizes the work item `2026-12-01T05-54-54Z-dot-becomes-the-shortcut-of-recent`.

## State

- **State:** Completed

## Setup

- **Tags:** [implementation]
- **Upstream branch:** `master`
- **Implementation branch:** `implementation/worktree/dot-shortcut-of-recent`
- **Base:** `0fc6baff`, from `master`, the commit holding this record as first written
- **Working location:** a branch and a worktree, at `../slasher-implementation-worktree-dot-shortcut-of-recent`. This working tree stays on `master`.
- **Participation:** unattended
- **Forecast:** none given.
- **Item:** `2026-12-01T05-54-54Z-dot-becomes-the-shortcut-of-recent`

## Plan, as accepted on 2026-11-30

1. Record the work as an implementation of the item. Commit the record on master.
2. Make /. an alias of /recent, not /next.
3. Keep /? on /recent for now. The clarify item gives it its new use.
4. Leave /next with no shortcut. /proceed stays its alias.
5. Change the shortcuts table, the command tables, the PROCESS help, and the two rules that name the shortcuts. Each rule records the change in its History.
6. Compile. Run the automated suite.
7. Commit on the branch. Merge it to master. Push nothing.
8. Conclude the record and the item Completed. Commit them on master.

## What happened

- `/.` is an alias of `/recent`. Its skill loads the recent-report rule.
- `/?` stays an alias of `/recent`, so `/recent` has two shortcuts, `/?` and `/.`, until the clarify item gives `/?` its new use.
- `/next` has no shortcut. `/proceed` stays its alias.
- The shortcuts table, the full command table's and the startup table's rows, the PROCESS help, and the `/process` skill name the change.
- The rules next-takes-the-next-step-of-the-work-under-way and a-command-domain-carries-its-rows-of-the-command-table name the change, with a History line each. The first carries a compressed text, revised and not re-checked, as earlier shortcut changes were.
- The automated suite passed: 160 test files.

## Confirmations

- **2026-11-30** — Participation: Unattended, stated by the engineer in the request, *Do i3 unattended*. The participation question was not asked, so no figures were shown.
- **2026-11-30** — Working location: Branch and worktree, selected by the engineer.
- **2026-11-30** — Plan: Accept, selected by the engineer.
- **2026-11-30** — Conclusion: Completed, as the accepted plan states. The work has no forecast, so no verdict question was asked.
- **2026-11-30** — Branch deletion: Delete, selected by the engineer. The worktree was removed, and the branch deleted. It was never pushed, so there was no remote branch.

---

Authored by Scott Bellware on Mon Nov 30 2026 at 22:17:17 PT
Changed by Scott Bellware on Mon Nov 30 2026 at 22:19:19 PT
Changed by Scott Bellware on Mon Nov 30 2026 at 22:19:27 PT
Changed by Scott Bellware on Mon Nov 30 2026 at 22:19:58 PT
