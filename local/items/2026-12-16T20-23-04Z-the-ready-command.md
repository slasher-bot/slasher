# The ready? command

**State:** Implementation

**Tags:** [work]

**As the operator stated it:** A "/ready? <record>" command that responds whether the item is ready to implement. It has a "/r" shortcut alias

## Settled

1. **2026-12-16** — A record is ready to implement only where every detail is a Settled resolution, defaults included.
2. **2026-12-16** — The answer is yes or no, then each open question.
3. **2026-12-16** — After a no, `/ready?` lists the open questions, then puts each to the operator through the selection interface, and records the answers as Settled resolutions.
4. **2026-12-16** — `/ready?` takes any item and any implementation record. A record not meant to be implemented, such as a note, gets the answer that it is not implemented.
5. **2026-12-16** — A bare `/ready?` asks which record through the selection interface, every time.
6. **2026-12-16** — The rule for `/ready?` is a system rule in the foundation package, with its command in the Slasher plugin.
7. **2026-12-16** — The shortcut alias is `/r?`, not `/r`, which stays the `prose` package's shortcut for `/prose reject`.
8. **2026-12-16** — `/ready?` is in the PROCESS command domain, beside `/next?`. `/process help` prints its help, and `/ready? help` says the command takes no `help`.
9. **2026-12-16** — A yes answers *Ready to implement.*, then asks through the selection interface whether to start the work.
10. **2026-12-16** — A no answers *Not ready to implement.*, then the open questions as a numbered list. A record not meant to be implemented answers *<record> is not implemented: it is a <kind>.*, as *it is a note*.
11. **2026-12-16** — Once the answers are recorded, `/ready?` checks the record again, and answers *Ready to implement.*, with the offer to start, or *Not ready to implement.*, with what is still open.

Carried by the implementation `2026-12-16T20-38-37Z-ready-command`.

---

Authored by Scott Bellware on Wed Dec 16 2026 at 12:23:04 PT
Changed by Scott Bellware on Wed Dec 16 2026 at 12:26:47 PT
Changed by Scott Bellware on Wed Dec 16 2026 at 12:28:53 PT
Changed by Scott Bellware on Wed Dec 16 2026 at 12:34:31 PT
Changed by Scott Bellware on Wed Dec 16 2026 at 12:35:50 PT
Changed by Scott Bellware on Wed Dec 16 2026 at 12:38:37 PT
