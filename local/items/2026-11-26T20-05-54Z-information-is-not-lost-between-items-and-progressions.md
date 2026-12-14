# Information is not lost between an item and its progression

**State:** Completed

**Tags:** [work]

**As the engineer stated it:** Make sure that information is not lost between items and progressions. Determine where new information goes.

When a progression is created for an item, the two records name each other, and either can take what is learned as the work goes on: findings, decisions, sources, and the engineer's words. Nothing settles which. Information written to one can be missed by a reader of the other, and the progression's record can end without what the item gathered. This settles where new information goes while a progression carries an item's work, and what each record holds.

## Progression

The implementation `2026-11-29T17-25-27Z-item-progression-split` carries this item's work.

## Settled

- **2026-11-29** — The item records what the work should produce, and the progression records how it went. Design and analysis go on the item. Implementation details go on the progression. Selected by the engineer.
- **2026-11-29** — A decision about what the work produces is a design decision, and goes on the item as a dated Settled resolution, even when it is made during the progression. It is in the engineer's words where the engineer stated it, and notes that it came during the progression. The progression's *What happened* names it in a line and points to the item, and says what was redone where it changes work already on the branch. The test: a decision that would still matter after the branch is deleted, because a user would notice it, is a design decision.
- **2026-11-29** — A decision about how the work is done stays on the progression: the plan, the working location, participation, confirmations, checks, tests, and the means of building and checking. A point of the engineer's that settles nothing goes in the item's body, not as a Settled resolution. A point that is new work becomes a new item.
- **2026-11-29** — Each fact is written in one place. The other record points to it and does not repeat it.
- **2026-11-29** — At the conclusion, the item and the progression are reconciled. The agent reads the progression's *What happened*, carries to the item as a Settled resolution any design decision that did not reach it, noting that the progression made it, and adds to the item a closing line naming the progression's concluding state and its path. Then the item takes its concluding state.

## Rules it changes

- the the-items-directory-holds-one-file-per-item rule: the item holds every design decision, including one made during a progression, and takes the closing line
- the the-progressions-directory-holds-one-record-per-progression rule: *What happened* points to the item for a design decision
- the a-progression-runs-on-a-branch-to-a-declared-end rule: the reconciliation at the conclusion

**2026-11-29 — Concluded.** The implementation `2026-11-29T17-25-27Z-item-progression-split` concluded Completed: `local/implementations/2026-11-29T17-25-27Z-item-progression-split.md`.

---

Authored by Scott Bellware on Thu Nov 26 2026 at 12:05:54 PT
Changed by Scott Bellware on Sun Nov 29 2026 at 09:24:01 PT
Changed by Scott Bellware on Sun Nov 29 2026 at 09:25:27 PT
Changed by Scott Bellware on Sun Nov 29 2026 at 09:30:07 PT
Changed by Scott Bellware on Sun Nov 29 2026 at 09:42:23 PT
