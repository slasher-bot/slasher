# Instructions in a file the agent reads

**State:** Open

**Tags:** [work]

**As the operator stated it:** When giving instructions, write them in a file and have the agent read what's new for new things to do. Can reset by re-writing. This requires a new item type: instruction.

## Settled

1. **2026-12-16** — The instructions file is an item, tagged `[instruction]`, in `slasher/local/items/`.
2. **2026-12-16** — A project may have several instruction items. The command names which one, and asks where it is not clear.
3. **2026-12-16** — The agent marks each instruction in the item as read when it takes it. The unmarked instructions are the new ones.
4. **2026-12-16** — Rewriting an instruction item resets it. Instructions read and not finished are dropped.
5. **2026-12-16** — The agent reads an instruction item only on a command.
6. **2026-12-16** — The command is `/instructions`, with `/instruct` as an alias. Its `read` subcommand reads the item for new instructions, with `/ir` as a shortcut.
7. **2026-12-16** — An instruction item starts Open, becomes Active at its first read, and concludes Completed when the operator says it is done. It takes the other states every item takes.
8. **2026-12-16** — The operator writes and changes an instruction item in an editor, then tells the agent to act on what is new. The agent carries out each new instruction when told.
9. **2026-12-16** — Each instruction is a paragraph, separated from the next by a blank line.
10. **2026-12-16** — The agent marks an instruction it has carried out with the `[read]` tag and the read date, at the start of the paragraph, as `[read] [Wed Dec 16 2026]`.
11. **2026-12-16** — Besides `read`, `/instructions` takes `new`, `list`, `open`, and `help`.
12. **2026-12-16** — The rule for instruction items is a system rule in the foundation package, with its command in the Slasher plugin.
13. **2026-12-16** — A bare `/instructions` creates a new instruction item.
14. **2026-12-16** — Given no title, `/instructions` asks for the new item's title through the selection interface, then creates the item.

---

Authored by Scott Bellware on Tue Dec 15 2026 at 23:18:38 PT
Changed by Scott Bellware on Wed Dec 16 2026 at 12:06:35 PT
Changed by Scott Bellware on Wed Dec 16 2026 at 12:19:48 PT
Changed by Scott Bellware on Wed Dec 16 2026 at 12:21:41 PT
Changed by Scott Bellware on Wed Dec 16 2026 at 12:28:53 PT
