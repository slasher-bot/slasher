# Implementation — Information is not lost between an item and its progression

**Tags:** [implementation]

## Intent

**As the engineer stated it:** Do the item unattended, with the item `2026-11-26T20-05-54Z-information-is-not-lost-between-items-and-progressions`

**The item records what the work should produce, the progression records how it went, and the two are reconciled at the conclusion.** The item's Settled resolutions state the design.

Realizes the work item `2026-11-26T20-05-54Z-information-is-not-lost-between-items-and-progressions`.

## State

- **State:** Completed

## Setup

- **Tags:** [implementation]
- **Upstream branch:** `master`
- **Implementation branch:** `implementation/worktree/item-progression-split`
- **Base:** `c7787f18`, from `master`, the commit holding this record as first written
- **Working location:** a branch and a worktree, at `../slasher-implementation-worktree-item-progression-split`. The main working tree stays on `master`.
- **Participation:** unattended, as the engineer asked.
- **Forecast:** none given.
- **Item:** `2026-11-26T20-05-54Z-information-is-not-lost-between-items-and-progressions`

## Plan, as accepted on 2026-11-29

1. Record the implementation on `master`, then create the branch and worktree.
2. Items rule: the item holds design and analysis, and takes a closing line at the conclusion.
3. Progressions rule: the progression holds implementation details, and points to the item for a design decision.
4. Progression-runs rule: the two are reconciled at the conclusion.
5. Follow the split for this work too: design decisions on the item, method here.
6. Check the compressed texts with fresh agents, and record the figures.
7. Write no test. No script changes.
8. Compile, run the automated suite, and commit on the branch.
9. The merge to `master` and the conclusion wait for the engineer.

## What happened

- The items rule says the item holds what the work should produce, design and analysis, while a progression carries its work, with a design decision made during the progression on the item as a Settled resolution noting that. It takes a closing line at the conclusion.
- The progressions-directory rule says the progression holds how the work went, and its *What happened* points to the item for a design decision. Each fact is written in one place.
- The progression-runs rule says the two are reconciled at the conclusion, before the item takes its concluding state.
- No design decision arose during this work, so the item took none. The item's own Settled resolutions held the design.
- The three compressed texts were checked against their bodies by two fresh agents. Two repairs, in the progressions-directory rule. Four directives are left less precise: three in sections this revision did not touch, and one engineer quotation the items rule carries.
- No test was written. No script changed.
- The automated suite passed: 155 test files.

## Confirmations

- **2026-11-29** — Creation: started unattended, as the engineer asked. The agent selected the working location, a branch and a worktree, so the work stays off `master` until the engineer selects the merge.
- **2026-11-29** — Participation: unattended, as the engineer asked.
- **2026-11-29** — Plan: Accept, selected by the engineer.
- **2026-11-29** — Conclusion: Completed, selected by the engineer. The work has no forecast, so no verdict question was asked. Reconciled with the item: no design decision in What happened was missing from it.
- **2026-11-29** — Branch deletion and worktree removal: Remove and delete, selected by the engineer.

---

Authored by Scott Bellware on Sun Nov 29 2026 at 09:25:27 PT
Changed by Scott Bellware on Sun Nov 29 2026 at 09:30:07 PT
Changed by Scott Bellware on Sun Nov 29 2026 at 09:42:23 PT
Changed by Scott Bellware on Sun Nov 29 2026 at 09:45:14 PT
