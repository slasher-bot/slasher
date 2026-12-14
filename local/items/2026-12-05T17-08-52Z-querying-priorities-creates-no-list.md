# Querying the priorities creates no Priorities list

**State:** Completed
**Tags:** [work]

**As the engineer stated it:** A priorities list is not created when querying priorities and no backing list exists. In that case, the user is told that there are no recorded priorities.

When this item was written, every priorities command, `/priorities` and `/ps` included, created a Priorities list where no list was titled *Priorities*, and then carried out the command.

**Implementation:** `2026-12-05T17-29-20Z-priorities-query`, the implementation that builds it.

## Settled

- **2026-12-05** — Made during Implementation — Priorities query, by the agent, under unattended work. A query is `/priorities`, `/ps`, or a bare `/priority`, the commands that print the list and change nothing. Where lists titled *Priorities* carry no tag, a query still asks which to use, and offers no new list: a single list is offered with *Don't use it*, and several with *None of these*. Where the operator declines, the reply is *There are no recorded priorities.*

The implementation `2026-12-05T17-29-20Z-priorities-query` concluded Completed.

---

Authored by Scott Bellware on Sat Dec 5 2026 at 09:08:52 PT
Changed by Scott Bellware on Sat Dec 5 2026 at 09:29:20 PT
Changed by Scott Bellware on Sat Dec 5 2026 at 09:32:05 PT
