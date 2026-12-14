# An articles, reports, or contents list or collection

**State:** Completed
**Tags:** [work]

**As the engineer stated it:** An articles/reports/contents list or collection

## Proposal — Wed Dec 2 2026

The agent proposed this in answer to the engineer's request for a facility native to Slasher. The engineer asked for it to be added here. Nothing in it is settled.

**The need, as a Slasher project keeps it today.** A content project keeps a plan item that lists the reports to write, highest priority first. The engineer reorders the list to change a report's priority. Some entries name the item that carries the report, and some are only a title. A *Published* section below lists the finished reports, each with its date. The item is changed by editing the list, about 50 times in ten days.

**A list is a new kind of item.** It is an item tagged `[list]` in `slasher/local/items/`, with a title, a `**State:**` line, a `**Tags:**` line, and a provenance footer.

1. Its body is a numbered list, and the number is the priority.
2. An entry is a title, and the path of its record where one exists.
3. A `## Done` section below holds the finished entries, each with its date. A list may give the section its own name, such as *Published*.
4. The priority is held in the list. The items' `**Priority:**` lines are not used, since they rank every item in the project in one sequence, and a re-rank changes many files.

**Commands, in a `/list` command domain:**

1. `/list new <title>` creates one.
2. `/list <name>` prints it as a table: an ordinal, the title, the state of the linked record, and the finished entries below.
3. `/list add <title>` adds an entry at the bottom, or at a position given.
4. `/list move <n> to <m>` reorders, and `/list top <n>` moves an entry to the top.
5. `/list link <n> <record>` attaches an existing record to an entry.
6. `/list start <n>` creates the item or the content progression for an entry, and links it.
7. `/list done <n> [date]` moves an entry to the finished section, with its date.
8. `/lists` lists the lists.

**How it fits.**

1. A list settles nothing and sequences no tasks, so it is its own kind, not a `[plan]`.
2. It is Open while it holds entries, and concludes Completed or Discontinued, as a work item does.
3. A log entry is written on its creation and at each change of its state, not at each reorder. The footer records each reorder.
4. It is general, as a reading list or a release checklist is the same shape, so it belongs in `foundation`.
5. The project's existing item that holds its list converts to a list as it stands.

**The name.** The record is a *list*. `/list` was an alias of `/item list`, and was discontinued on Wed Dec 2 2026 so that it can name this record. *Collection* was proposed first, and was set aside because it also names the brainstorm collection file.

**Implementation:** `2026-12-02T23-32-19Z-the-list`, the implementation that builds it.

## Settled

- **2026-12-02** — The record and its command domain are named *list*, `/list`, not *collection*. **As the engineer stated it:** In i1, change "collection" to "list"
- **2026-12-02** — The proposal is accepted, as amended by the resolutions below. **As the engineer stated it:** Yes
- **2026-12-02** — A list's name gives way to a command. `/list <name>` reads a first word that is one of `/list`'s subcommands as that subcommand, as every Slasher command does, so a list named *add* is not printed by `/list add`. **As the engineer stated it:** Commands have precedence throughout Slasher
- **2026-12-02** — One line of a list is an **entry**. **As the engineer stated it:** Entry
- **2026-12-02** — A list concludes when the operator says it is done, not when it is empty. **As the engineer stated it:** When the user say it is done
- **2026-12-02** — The list belongs in the `foundation` package. **As the engineer stated it:** Foundation
- **2026-12-02** — Made during Implementation — The list, by the agent, under unattended work. `add`, `move`, `top`, `link`, and `done` act on the current list: the list last printed, created, or changed in the session, and where there is none, the agent asks which. An entry is named by its number, as `3`, or as `e3`. A bare `/list` asks which list to print. A done entry carries its date in square brackets after its title, as `[Tue Dec 1 2026]`, and the Done section holds the most recently done first. A list's entry gives a record's path from the project root. `/lists` has a row of its own in the command table.

**Concluded:** Implementation — The list is Completed, `local/implementations/2026-12-02T23-32-19Z-the-list.md`.

## Out of Scope / Deferred

- **`/list start`** — what it creates is not settled, and it is not built with the rest. **As the engineer stated it:** Nothing yet. I will address that in the future
- **The name of the finished section** — how a list gives its finished section its own name, such as *Published*, is not settled.

---

Authored by Scott Bellware on Wed Dec 2 2026 at 11:24:19 PT
Changed by Scott Bellware on Wed Dec 2 2026 at 14:16:40 PT
Changed by Scott Bellware on Wed Dec 2 2026 at 15:12:16 PT
Changed by Scott Bellware on Wed Dec 2 2026 at 15:21:45 PT
Changed by Scott Bellware on Wed Dec 2 2026 at 15:32:19 PT
Changed by Scott Bellware on Wed Dec 2 2026 at 15:40:08 PT
