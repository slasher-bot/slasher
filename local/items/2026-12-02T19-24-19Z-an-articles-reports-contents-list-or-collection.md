# An articles, reports, or contents list or collection

**State:** Open
**Tags:** [work]

**As the engineer stated it:** An articles/reports/contents list or collection

## Proposal — Wed Dec 2 2026

The agent proposed this in answer to the engineer's request for a facility native to Slasher. The engineer asked for it to be added here. Nothing in it is settled.

**The need, as a Slasher project keeps it today.** A content project keeps a plan item that lists the reports to write, highest priority first. The engineer reorders the list to change a report's priority. Some entries name the item that carries the report, and some are only a title. A *Published* section below lists the finished reports, each with its date. The item is changed by editing the list, about 50 times in ten days.

**A collection is a new kind of item.** It is an item tagged `[collection]` in `slasher/local/items/`, with a title, a `**State:**` line, a `**Tags:**` line, and a provenance footer.

1. Its body is a numbered list, and the number is the priority.
2. An entry is a title, and the path of its record where one exists.
3. A `## Done` section below holds the finished entries, each with its date. A collection may give the section its own name, such as *Published*.
4. The priority is held in the collection. The items' `**Priority:**` lines are not used, since they rank every item in the project in one sequence, and a re-rank changes many files.

**Commands, in a `/collection` command domain:**

1. `/collection new <title>` creates one.
2. `/collection <name>` prints it as a table: an ordinal, the title, the state of the linked record, and the finished entries below.
3. `/collection add <title>` adds an entry at the bottom, or at a position given.
4. `/collection move <n> to <m>` reorders, and `/collection top <n>` moves an entry to the top.
5. `/collection link <n> <record>` attaches an existing record to an entry.
6. `/collection start <n>` creates the item or the content progression for an entry, and links it.
7. `/collection done <n> [date]` moves an entry to the finished section, with its date.
8. `/collections` lists the collections.

**How it fits.**

1. A collection settles nothing and sequences no tasks, so it is its own kind, not a `[plan]`.
2. It is Open while it holds entries, and concludes Completed or Discontinued, as a work item does.
3. A log entry is written on its creation and at each change of its state, not at each reorder. The footer records each reorder.
4. It is general, as a reading list or a release checklist is the same shape, so it belongs in `foundation`.
5. The project's existing list item converts to a collection as it stands.

**The name.** *Collection* names nothing else in Slasher except the brainstorm collection file, which stays outside the repository. The two uses can still be confused. *Queue* and *list* are the alternatives. `/list` already lists items.

---

Authored by Scott Bellware on Wed Dec 2 2026 at 11:24:19 PT
Changed by Scott Bellware on Wed Dec 2 2026 at 14:16:40 PT
