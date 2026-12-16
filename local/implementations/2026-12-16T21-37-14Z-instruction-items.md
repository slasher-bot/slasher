# Implementation — Instruction items

**Tags:** [implementation]

## Intent

**As the operator stated it:** When giving instructions, write them in a file and have the agent read what's new for new things to do. Can reset by re-writing. This requires a new item type: instruction.

**An instruction item holds the operator's instructions, and `/instructions read` reads the new ones, confirms them, and carries them out.**

Realizes the work item `2026-12-16T07-18-38Z-instructions-in-a-file-the-agent-reads`.

## State

- **State:** Completed

## Setup

- **Tags:** [implementation]
- **Upstream branch:** `master`
- **Implementation branch:** `implementation/worktree/instruction-items`
- **Base:** `9ce314e2`, from `master`, the commit holding this record as first written
- **Working location:** branch and worktree, at `../slasher-implementation-worktree-instruction-items`. The main working tree stays on `master`.
- **Participation:** unattended
- **Forecast:** none given.
- **Item:** `2026-12-16T07-18-38Z-instructions-in-a-file-the-agent-reads`

## Plan, as accepted on 2026-12-16

1. Write the implementation record Active, with its log entry. Make i1 Implementation, with its log entry. Commit them on master with i1's new resolutions.
2. Create the branch implementation/worktree/instruction-items in a worktree beside this repository.
3. Write the foundation rule an-instruction-item-holds-instructions-the-agent-reads-on-command. It states i1's 21 resolutions as directives, with 20 and 21 in place of what they replace. Its trigger is /instructions, /instruct, or /ir, or creating, reading, or changing an instruction item.
4. Write its compressed text, check it with a fresh lister and a fresh checker, and record the figures.
5. Add [instruction] to the items rule as a kind that starts Open and concludes Completed. Revise its compressed text, with a History line.
6. Add the /instructions skill with its own help.md, and the /instruct and /ir skills.
7. Add /instructions, its subcommands, /instruct, and /ir to the ITEMS help, and /ir to the shortcuts table. Add no command-table row.
8. Compile, run the automated tests, and commit on the branch.
9. Conclude the implementation Completed, and conclude i1. The merge to master and the branch deletion wait for the operator's selection.

## What happened

- The foundation rule an-instruction-item-holds-instructions-the-agent-reads-on-command states the item's resolutions as directives, with resolutions 20 and 21 in place of what they replace.
- Its compressed text was checked by a fresh lister and a fresh checker: 28 directives, 27 kept, 1 less precise, 0 lost. One repair followed, and a fresh re-check found all 28 kept. A directive the lister found in the trigger, the operator asking in words, was added to the compressed text before the first check.
- The items rule names `[instruction]` as a kind that starts Open and concludes Completed when the operator says it is done. Its compressed text was revised, with a Compression line and a History line, and not re-checked.
- The `/instructions`, `/instruct`, and `/ir` skills load the rule. `/item help` lists the commands, and the shortcuts table lists `/ir`.
- `/instructions help` prints a file named `instructions-help.md`, not `help.md`, because the plugin build puts every `help.md` into the full Slasher help. The commands then show once in `/slasher help`, under ITEMS.
- The design decisions made during the work are on the item, as Settled resolutions.
- No script changed, so no test was written. The automated tests pass: 161.

## Confirmations

- **2026-12-16** — Start: Start, selected by the operator, at the offer *Ready to implement.*
- **2026-12-16** — Working location: Branch and worktree, selected by the operator.
- **2026-12-16** — Participation: Unattended, selected by the operator. Agent's confidence 65%, risk of redo 35%, It'll work 85%, Your approval 70%, attended confidence 88%. The warning was shown, and Attended was recommended.
- **2026-12-16** — Plan: Accept, selected by the operator.
- **2026-12-16** — Conclusion: Completed, as the accepted plan states. The work has no forecast, so no verdict question was asked.
- **2026-12-16** — Merge: Merge, selected by the operator. `master` fast-forwarded to `5027e80b`.
- **2026-12-16** — Branch deletion: Delete, selected by the operator. The worktree was removed and the branch deleted. The branch was never pushed, so there was no remote branch.

---

Authored by Scott Bellware on Wed Dec 16 2026 at 13:37:14 PT
Changed by Scott Bellware on Wed Dec 16 2026 at 13:40:54 PT
Changed by Scott Bellware on Wed Dec 16 2026 at 13:41:15 PT
