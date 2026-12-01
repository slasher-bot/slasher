# Implementation — Startup symbol shortcuts

**Tags:** [implementation]

## Intent

**As the engineer stated it:** Propse a plan for i1

**The sentence below the startup table names each shortcut alias that starts with a symbol beside its command, as it already names those that start with a letter.**

Realizes the work item `2026-12-01T07-47-38Z-the-startup-sentence-names-shortcuts-beside-their-commands`.

## State

- **State:** Active

## Setup

- **Tags:** [implementation]
- **Upstream branch:** `master`
- **Progression branch:** `implementation/worktree/startup-symbol-shortcuts`
- **Working location:** a branch and a worktree, at `../slasher-implementation-worktree-startup-symbol-shortcuts`. This working tree stays on `master`.
- **Participation:** unattended
- **Forecast:** none given.
- **Item:** `2026-12-01T07-47-38Z-the-startup-sentence-names-shortcuts-beside-their-commands`

## Plan, as accepted on 2026-12-01

1. Record the work as an implementation of the item. Commit the record on `master`.
2. Add the gap analysis and the decision to the item as dated Settled resolutions.
3. Write the tests first. A shortcut alias that starts with a symbol stands in parentheses after its command. A command with both kinds names both, in the order of the table. The test that expects symbol shortcuts to be left out changes to match.
4. Change the plugin build so it no longer skips a shortcut alias that starts with a symbol.
5. Change the a-command-domain-carries-its-rows-of-the-command-table rule, with a History line and a footer line.
6. Compile, and run the automated suite.
7. Commit. Merge to `master`. Conclude the record and the item Completed, and commit them.

## What happened

## Confirmations

- **2026-12-01** — Plan: Accept, selected by the engineer.
- **2026-12-01** — Working location: Branch and worktree, selected by the engineer.
- **2026-12-01** — Participation: Unattended, selected by the engineer. Agent's confidence 85%, risk of redo 15%, It'll work 92%, Your approval 85%, attended confidence 94%. The warning was not shown, and Attended was not recommended.

---

Authored by Scott Bellware on Tue Dec 1 2026 at 12:10:35 PT
