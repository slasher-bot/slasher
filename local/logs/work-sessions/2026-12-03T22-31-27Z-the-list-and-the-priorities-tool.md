# Work Session — The list and the priorities tool

This work session started with a shortcut alias for the next paragraph of a line edit, and a publish of the packages. It then turned to a new kind of record: a list that holds entries in priority order, which a Slasher project had kept by hand in a plan item. The list was proposed, settled, and built in `foundation`. The work session ended with a priorities tool built on the list, copied from the commands one project kept as its own.

This is the communicable record of the work session, its guided tour. The durable records it points to are the source of truth.

## 1. A shortcut alias for the next paragraph

The engineer asked for `/n` as a shortcut alias of `/prose line-edit next`, then asked whether `/>` can be used, and replaced `/n` with it. The skill's directory is named in words, `greater-than`, and the skill's `name` field gives `>`, as `/.` and `/'` do. The change is commit `76a14301`.

## 2. A publish, and a refresh of the Slasher projects

The packages were published and the Slasher projects refreshed. Two projects were left out, each by the engineer's selection: one on the first refresh, and one on the second, because a tracked file in it had an uncommitted change. The selections are in the log.

## 3. The list

A Slasher project kept a list of reports to write as a plan item: reordered often, some entries naming the item that carries the report, and a section of the published ones. The engineer asked for a facility native to Slasher, and the agent proposed a new kind of item. *Collection* was proposed first, and set aside for **list**, since it also names the brainstorm collection file.

- **list** — an item tagged `[list]` that holds entries in priority order, with a Done section of the entries that are finished.
- **entry** — one line of a list: a title, and the path of the record that carries its work, where one does.

The `/list` alias of `/item list` was suspended so that `/list` could name the new domain. The engineer settled the design: a command takes precedence over a list's name, a line is an *entry*, a list ends when the operator says it is done, and it belongs in `foundation`. `/list start` is out of scope. The settled resolutions are on the item `2026-12-02T19-24-19Z-an-articles-reports-contents-list-or-collection`, and the build is the progression `2026-12-02T23-32-19Z-the-list`, built unattended on its own branch.

The project's list of reports was then converted to a `[list]` as it stood, and the README took the `/list` and `/lists` rows.

## 4. Two new items

- **i1** — an argument to `/brainstorm` names a record: `2026-12-03T03-22-00Z-an-argument-to-brainstorm-names-a-record`. It is Open.
- **i2** — a priorities tool in `foundation`, copied from the commands one project kept as a local rule: `2026-12-03T21-12-03Z-a-priorities-tool-in-foundation-copied-from-the-system-project`.

## 5. The priorities tool

The agent proposed the plan for i2, and the engineer settled what remained:

- `/priority new <title>`, and `/priority` followed by words that are no subcommand, add one entry, and create the Priorities list where there is none.
- The list is marked by a tag, not by a setting in the machine's registry. `[priorities]` could read as a topic, so the engineer selected `[priorities-list]`.

- **Priorities list** — the list tagged `[priorities-list]` beside `[list]`. One list in a project carries it, and `/priorities` and `/priority` act on it without its being named.

The first run finds the list in four steps: use the tagged list, create one where no list is titled *Priorities*, and ask which to use where one or more untagged lists carry that title. The build is the progression `2026-12-03T22-25-07Z-priorities`, done unattended and merged to `master`.

## Takeaways

- A list keeps an order in one file, where a reorder changes one line.
- Commands take precedence over a list's name throughout Slasher.
- A role a record plays is marked by a tag in the record, so it is committed with it, and needs no setting kept elsewhere.

## Glossary

- **list** — an item tagged `[list]` that holds entries in priority order, with a Done section of the entries that are finished.
- **entry** — one line of a list: a title, and the path of the record that carries its work, where one does. Its number is its priority.
- **Priorities list** — the list tagged `[priorities-list]`, which `/priorities` and `/priority` act on.

## Where the durable records live

- Rules: the a-list-is-an-item-that-holds-entries-in-priority-order rule and the priorities-and-priority-act-on-the-priorities-list rule, in `foundation`. The rows rule, the items rule, and the dates rule, amended.
- Vocabulary: *list*, *entry*, and *Priorities list*, in `foundation`'s vocabulary.
- Items: `2026-12-02T19-24-19Z-an-articles-reports-contents-list-or-collection`, `2026-12-03T03-22-00Z-an-argument-to-brainstorm-names-a-record`, `2026-12-03T21-12-03Z-a-priorities-tool-in-foundation-copied-from-the-system-project`.
- Progressions: `2026-12-02T23-32-19Z-the-list`, `2026-12-03T22-25-07Z-priorities`.
- The log, from Wed Dec 2 2026 to Thu Dec 3 2026.

---

Authored by Scott Bellware on Thu Dec 3 2026 at 14:31:27 PT
