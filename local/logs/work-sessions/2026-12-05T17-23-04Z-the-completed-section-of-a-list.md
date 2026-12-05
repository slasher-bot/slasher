# Work Session — The Completed section of a list

This work session started with a change of wording in the heading `/current` prints above the progressions. It turned to the section of a list that holds its finished entries, which was named *Done*. The engineer recorded a work item to name it *Completed*, settled the two questions it left open, and had it built unattended. The section was named Completed in the rules, the commands, and the installer. The work session ended with a second work item built unattended: a query of the priorities creates no Priorities list.

This is the communicable record of the work session, its guided tour. The durable records it points to are the source of truth.

## 1. The progressions heading

The engineer asked for the heading *Progressions (feature, experiment, content)* to read *Progressions (features, experiments, content)*. The heading is in the rule on printed lists of records. The change is commit `bf815135`.

## 2. The Completed section of a list

The engineer recorded i2: a list such as the Priorities list holds its finished entries in a *Completed* section, not a *Done* section. Every work item already concludes in the state *Completed*, so the section now uses the same word. Asked to explain the item, the agent named two open questions, and the engineer settled both:

- `/list done` is renamed `/list complete`.
- Lists already written with a `## Done` section are changed by a migration.

The settled resolutions are on the item `2026-12-05T05-39-40Z-action-lists-have-a-completed-list-not-a-done-list`.

- **Completed section** — the section of a list below its numbered entries that holds the finished ones, each with its completion date. `/list complete <n>` and `/priority complete <n>` move an entry there.

## 3. A second item

The engineer recorded i3: querying the priorities, as with `/priorities`, creates no Priorities list where none exists, and says that there are no recorded priorities. It is Open: `2026-12-05T17-08-52Z-querying-priorities-creates-no-list`.

## 4. The build

The engineer asked for i2 to be done unattended. The engineer accepted the agent's plan, and the agent built it on its own branch:

- The list rule, the priorities rule, the items rule, and the `foundation` vocabulary name the Completed section and the `complete` subcommand.
- The commands, their help, and their rows match.
- `install.sh` changes the `## Done` heading to `## Completed` in each list in a project, with a test. No list in this repository needed to change.

The agent decided that `/priority complete` replaces `/priority done`, since each `/priority` subcommand mirrors `/list`'s. The list rule quotes the engineer's words from the item without the sentences that name a Slasher project, because a package rule does not name one. The progression is `2026-12-05T17-16-58Z-completed-list`, merged to `master`. The migration record is `2026-12-05T17-17-18Z-list-done-sections-become-completed`, and the loop record is `2026-12-05T17-20-04Z-completed-list`.

## 5. The priorities query

The engineer asked for i3 to be done unattended, and accepted the agent's plan. The priorities rule now names a **query**: `/priorities`, `/ps`, or a bare `/priority`, the commands that print the list and change nothing. Where no list backs a query, it prints *There are no recorded priorities.* and creates nothing. A command that changes the list, such as `/priority add`, still creates it. Where lists titled *Priorities* carry no tag, a query still asks which to use, and offers no new list. The progression is `2026-12-05T17-29-20Z-priorities-query`, merged to `master`.

- **query** — of the priorities, a command that prints the Priorities list and changes nothing: `/priorities`, `/ps`, or a bare `/priority`.

## Takeaways

- A list's finished entries sit in a Completed section, the word a work item concludes with.
- A change to a norm that records already written carry is a migration, and in a Slasher project the installer carries it out.
- Quoting the engineer in a package rule leaves out the name of a Slasher project.
- A command that only prints a record does not create it.

## Glossary

- **Completed section** — the section of a list that holds its finished entries, each with its completion date.
- **query** — of the priorities, a command that prints the Priorities list and changes nothing.

## Where the durable records live

- Rules: the a-list-is-an-item-that-holds-entries-in-priority-order rule, the priorities-and-priority-act-on-the-priorities-list rule, the the-items-directory-holds-one-file-per-item rule, and the a-printed-list-of-records-is-formatted-as-a-table-or-as-a-list-of-rows rule, in `foundation`.
- Vocabulary: *list*, in `foundation`'s vocabulary.
- Items: `2026-12-05T05-39-40Z-action-lists-have-a-completed-list-not-a-done-list`, `2026-12-05T17-08-52Z-querying-priorities-creates-no-list`.
- Progressions: `2026-12-05T17-16-58Z-completed-list`, `2026-12-05T17-29-20Z-priorities-query`.
- Migration: `2026-12-05T17-17-18Z-list-done-sections-become-completed`.
- Loop record: `2026-12-05T17-20-04Z-completed-list`.
- Code: `system/foundation/install.sh`, and the test `test/automated/install-list-completed.sh`.
- The log, from Sat Dec 5 2026.

---

Authored by Scott Bellware on Sat Dec 5 2026 at 09:23:04 PT
Changed by Scott Bellware on Sat Dec 5 2026 at 09:38:04 PT
