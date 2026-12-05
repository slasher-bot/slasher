# Implementation — Brainstorm into a record

**Tags:** [implementation]

## Intent

**As the engineer stated it:** Do i1 unattended

**`/brainstorm into <record>` brainstorms into an existing item or progression record, and adds the reframed points at the end of its body.**

Realizes the work item `2026-12-03T03-22-00Z-an-argument-to-brainstorm-names-a-record`.

## State

- **State:** Active

## Setup

- **Tags:** [implementation]
- **Upstream branch:** `master`
- **Progression branch:** `implementation/brainstorm-into`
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

## Confirmations

- **2026-12-05** — Plan: Accept, selected by the engineer.
- **2026-12-05** — Participation: Unattended, stated by the engineer in the request. No participation question was asked.
- **2026-12-05** — Working location: Branch only, selected by the agent. The branch keeps the partial work off `master`, and no other work runs alongside to need a worktree.

---

Authored by Scott Bellware on Sat Dec 5 2026 at 09:56:13 PT
Changed by Scott Bellware on Sat Dec 5 2026 at 09:57:51 PT
