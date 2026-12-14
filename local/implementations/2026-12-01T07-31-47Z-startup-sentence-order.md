# Implementation — Startup sentence order

**Tags:** [implementation]

## Intent

**As the engineer stated it:** Do i1 unattended

**The sentence below the startup table names the other commands in alphabetical order, with each shortcut alias kept with its command.**

Realizes the work item `2026-12-01T07-29-59Z-the-startup-sentence-lists-the-other-commands-in-alphabetical-order`.

## State

- **State:** Completed

## Setup

- **Tags:** [implementation]
- **Upstream branch:** `master`
- **Implementation branch:** none. The work is built on `master`.
- **Working location:** the current branch, `master`. Nothing is created, and there is nothing to merge.
- **Participation:** unattended
- **Forecast:** none given.
- **Item:** `2026-12-01T07-29-59Z-the-startup-sentence-lists-the-other-commands-in-alphabetical-order`

## Plan, as accepted on 2026-11-30

1. Record the work as an implementation of the item. Commit the record on master.
2. Write the test first. With the help order receipt, then cart, the sentence names the cart command first. Its shortcut alias stays with it, as /some-cart (/sc).
3. Change the plugin assembler. It sorts the sentence's names alphabetically, without the slash and without regard to case. A shortcut alias stays in parentheses after its command.
4. Change the command-domain rule's sentence passage, and record the change in its History.
5. Compile. Run the automated suite.
6. Commit on the branch. Merge it to master. Push nothing.
7. Conclude the record and the item Completed. Commit them on master.

## What happened

- The test `command-table-startup-alphabetical` was written first, with a help order that is not alphabetical. It failed, then passed.
- The plugin assembler sorts the sentence's names without the slash and without regard to case. A shortcut alias stays in parentheses after its command.
- The test `command-table-startup-shortcut-alias` expected the help order, and now expects alphabetical order.
- The rule a-command-domain-carries-its-rows-of-the-command-table states the order, quotes the engineer's words, and records the change in its History. It carries no compressed text.
- Commit `09b1c735`, on `master`. The automated suite passed: 161 test files.

## Confirmations

- **2026-11-30** — Participation: Unattended, stated by the engineer in the request, *Do i1 unattended*. The participation question was not asked, so no figures were shown.
- **2026-11-30** — Working location: The current branch, selected by the engineer. The plan's branch and merge in step 6 do not apply.
- **2026-11-30** — Plan: Accept, selected by the engineer.
- **2026-11-30** — Conclusion: Completed, as the accepted plan states. The work has no forecast, so no verdict question was asked. Built on the current branch, so there is no branch to delete.

---

Authored by Scott Bellware on Mon Nov 30 2026 at 23:31:47 PT
Changed by Scott Bellware on Mon Nov 30 2026 at 23:33:25 PT
