# Implementation — Brainstorm into a record

**Tags:** [implementation]

## Intent

**As the engineer stated it:** Do i1 unattended

**`/brainstorm into <record>` brainstorms into an existing item or progression record, and adds the reframed points at the end of its body.**

Realizes the work item `2026-12-03T03-22-00Z-an-argument-to-brainstorm-names-a-record`.

## State

- **State:** Completed

## Setup

- **Tags:** [implementation]
- **Upstream branch:** `master`
- **Implementation branch:** `implementation/brainstorm-into`
- **Base:** `94733a03`, from `master`
- **Working location:** the branch only. This working tree switches to it, and back at the conclusion.
- **Participation:** unattended
- **Forecast:** none given.
- **Item:** `2026-12-03T03-22-00Z-an-argument-to-brainstorm-names-a-record`

## Plan, as accepted on 2026-12-05

1. Start an implementation for the item, on the branch `implementation/brainstorm-into`, in this working tree. Commit its first record on `master`.
2. Change the brainstorming rule. `/brainstorm into <record>` starts brainstorming with an existing item or progression record as its destination. The record is named as `/open` names one: by an ordinal, a file name prefix, a path, or words from its title.
3. At the end, add the reframed points, then the operator's own words, at the end of the record's body, under a heading `## Brainstorm` with the date. The record keeps its state. Its footer takes a `Changed by` line, and it takes no log entry.
4. Rename the collection file for the record: its own prefix, then the record's name.
5. A concluded record cannot be named, because its record is historical. Where the words name no record, or a concluded one, say so and start nothing.
6. `into` takes no text after the record, since title words could not be told apart from the text. It takes no kind.
7. `/brainstorm resume` adds the next reframed version after the earlier one in the record.
8. Change the rule's compressed text, and check it with a fresh lister and a fresh checker. Change the brainstorm command, its help, and its argument hint.
9. Compile, rebuild the plugin, and run the automated tests. Commit each step on the branch.
10. Conclude the implementation Completed, and conclude the item Completed. The merge to `master` and the branch deletion wait for the engineer's selection.

## What happened

- The brainstorming rule states `/brainstorm into <record>`: the destination is an item or a progression record that has not concluded, named as `/open` names a record. At the end, the reframed points and the operator's words are added at the end of its body, under `## Brainstorm, <date>`. The record keeps its state and takes no log entry. A resumed brainstorm adds its next version after the earlier one.
- `/brainstorm` and its help name `into <record>`.
- The rule's compressed text took five points. A fresh lister found 75 directives. A fresh checker found 71 kept, 4 less precise, and 0 lost, and three repairs followed. A fresh re-check found all 75 kept.
- The design decisions made during the work are on the item, as a Settled resolution.
- No script changed, so no test was written. The automated tests pass: 162.

## Confirmations

- **2026-12-05** — Plan: Accept, selected by the engineer.
- **2026-12-05** — Participation: Unattended, stated by the engineer in the request. No participation question was asked.
- **2026-12-05** — Working location: Branch only, selected by the agent. The branch keeps the partial work off `master`, and no other work runs alongside to need a worktree.
- **2026-12-05** — Conclusion: Completed, as the accepted plan states. The work has no forecast, so no verdict question was asked.
- **2026-12-05** — Merge: Merge, selected by the engineer. `master` fast-forwarded to `acb997f6`.
- **2026-12-05** — Branch deletion: Delete, selected by the engineer. The branch was never pushed, so there was no remote branch.

---

Authored by Scott Bellware on Sat Dec 5 2026 at 09:56:13 PT
Changed by Scott Bellware on Sat Dec 5 2026 at 09:57:51 PT
Changed by Scott Bellware on Sat Dec 5 2026 at 10:01:33 PT
Changed by Scott Bellware on Sat Dec 5 2026 at 10:03:45 PT
