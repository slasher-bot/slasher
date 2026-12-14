# Action lists have a Completed list, not a Done list

**State:** Completed
**Tags:** [work]

**As the engineer stated it:** Action lists, like Priorities or Boardwatch's reports should have a "Completed" list, not a "Done" list. Presently, it's a "Done" list. It needs to be a "Completed" list. The rules that control the display need to be updated so that completed entries are move to the Completed list.

**Implementation:** `2026-12-05T17-16-58Z-completed-list`, the implementation that builds it.

## Settled

- **2026-12-05** — The `/list done` subcommand is renamed `/list complete`, to match the Completed section. Decided by the engineer.
- **2026-12-05** — Lists already written with a `## Done` section are changed to the `## Completed` heading, as a migration, planned in a migration record. Decided by the engineer.
- **2026-12-05** — Made during Implementation — Completed list, by the agent, under unattended work. `/priority complete <n>` replaces `/priority done <n>`, since each `/priority` subcommand does what the `/list` subcommand of the same name does. The installer changes a line that is exactly `## Done`, in an item tagged `[list]`, and nothing else.

The implementation `2026-12-05T17-16-58Z-completed-list` concluded Completed.

---

Authored by Scott Bellware on Fri Dec 4 2026 at 21:39:40 PT
Changed by Scott Bellware on Sat Dec 5 2026 at 09:05:20 PT
Changed by Scott Bellware on Sat Dec 5 2026 at 09:07:26 PT
Changed by Scott Bellware on Sat Dec 5 2026 at 09:16:58 PT
Changed by Scott Bellware on Sat Dec 5 2026 at 09:21:25 PT
