# Instructions in a file the agent reads

**State:** Completed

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
15. **2026-12-16** — `/instructions read` lists the new instructions, then carries them out in the same reply, in order.
16. **2026-12-16** — `/instructions list` lists every instruction item, whatever its state, oldest first, as `/items` lists items.
17. **2026-12-16** — `/instructions open` opens the instruction item in its default application, as `/open` does, and asks which item where it is not clear.
18. **2026-12-16** — `/instructions`, `/instruct`, and `/ir` are in the ITEMS command domain, and `/item help` prints their help.
19. **2026-12-16** — `/instructions help` prints its own help: the help of `/instructions`, its aliases, and its subcommands, apart from the rest of the ITEMS help. It is an exception to the rule that only a domain's help command takes `help`, as `/commit help` is.
20. **2026-12-16** — The work runs in this order: the operator writes the instructions, and tells the agent there are new ones. The agent reads them, and marks each new one `[read]` with the read date. It confirms its understanding with the operator, and asks whether to proceed. Once the operator confirms, it proceeds unattended. This replaces resolution 10's marking of an instruction once carried out, and resolution 15's carrying out in the same reply.
21. **2026-12-16** — When an instruction is carried out, the agent marks its paragraph `[completed]` with the date, after `[read]`. The instruction item stays Active, and the operator concludes it.
22. **2026-12-16** — `/instructions new` creates the item with no instructions, and with its log entry. Made by the implementation.
23. **2026-12-16** — A `[read]` or `[completed]` mark changes the item's content, not its state: it takes a `Changed by` footer line and no log entry. Made by the implementation.
24. **2026-12-16** — Where no paragraph is new, `/instructions read` says so and does nothing more. Where the operator declines to proceed, nothing is carried out, and the `[read]` marks stay. Made by the implementation.
25. **2026-12-16** — `/instructions help` prints its own help file, which the full Slasher help does not include, so `/slasher help` shows the commands once, under ITEMS. Made by the implementation.

Carried by the implementation `2026-12-16T21-37-14Z-instruction-items`.

The implementation `2026-12-16T21-37-14Z-instruction-items` concluded Completed: `slasher/local/implementations/2026-12-16T21-37-14Z-instruction-items.md`.

---

Authored by Scott Bellware on Tue Dec 15 2026 at 23:18:38 PT
Changed by Scott Bellware on Wed Dec 16 2026 at 12:06:35 PT
Changed by Scott Bellware on Wed Dec 16 2026 at 12:19:48 PT
Changed by Scott Bellware on Wed Dec 16 2026 at 12:21:41 PT
Changed by Scott Bellware on Wed Dec 16 2026 at 12:28:53 PT
Changed by Scott Bellware on Wed Dec 16 2026 at 13:10:16 PT
Changed by Scott Bellware on Wed Dec 16 2026 at 13:11:18 PT
Changed by Scott Bellware on Wed Dec 16 2026 at 13:14:37 PT
Changed by Scott Bellware on Wed Dec 16 2026 at 13:15:04 PT
Changed by Scott Bellware on Wed Dec 16 2026 at 13:37:14 PT
Changed by Scott Bellware on Wed Dec 16 2026 at 13:40:54 PT
