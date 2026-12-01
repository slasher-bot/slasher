# The startup table's sentence names shortcuts beside their commands

**State:** Completed
**Tags:** [work]

**As the engineer stated it:** Put the shortcuts next to their comand names in the startup. EG: "/?" is not printed with "/clarify". Do a gap analysis and chose which shortcuts should be printed in the startup screen.

When this item was written, the sentence below the startup table put a shortcut alias whose name starts with a letter in parentheses after its command, as `/commit (/c)`, and left out every shortcut alias whose name starts with no letter, such as `/?`, `/??`, `/%`, `/!`, and `/:`.

Its work is carried by the implementation `2026-12-01T20-10-35Z-startup-symbol-shortcuts`.

## Settled

- **2026-12-01** — The gap analysis found 18 shortcut aliases. The startup table or its sentence shows 11 of them. Five are left out because they start with a symbol: `/?` for `/clarify`, `/??` for `/pros-and-cons`, `/%` for `/estimate-confidence`, `/!` for `/unattended`, and `/:` for `/shortcuts`. Four are left out because they stand for a subcommand, which the sentence does not name: `/i` for `/items current`, `/le` for `/prose line-edit`, `/a` for `/prose accept`, and `/r` for `/prose reject`.
- **2026-12-01** — The sentence names the five shortcut aliases that start with a symbol beside their commands, as `/clarify (/?)` and `/shortcuts (/sc, /:)`. The four that stand for a subcommand stay out. `/:` prints the shortcuts table, which names them. Accepted by the engineer with the plan.
- **2026-12-01** — The shortcuts table named `/command-table` for `/;`, where the command table named `/commands`. The engineer then removed `/command-table`, and `/commands` is the command, with `/;` its alias.

The implementation `2026-12-01T20-10-35Z-startup-symbol-shortcuts` concluded Completed.

---

Authored by Scott Bellware on Mon Nov 30 2026 at 23:47:38 PT
Changed by Scott Bellware on Tue Dec 1 2026 at 12:10:35 PT
Changed by Scott Bellware on Tue Dec 1 2026 at 12:15:28 PT
