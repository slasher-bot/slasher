# A priorities tool in the foundation package, copied from the system project

**State:** Completed
**Tags:** [work]

**As the engineer stated it:** A priorities and priority management tool for the foundation package that is copied from the system project. If there is no list called "Priorities", then create one, and record which file it is so that the priorities commands can work on it. If there is a priorities list, then prompt the user whether to use it, or to create a new one. If there are already many priorities lists, then ask the user which is the one to use with the priorities commands, or whether to create a new one.

## Proposal — Thu Dec 3 2026

The agent proposed this at the engineer's request. The engineer asked for it to be recorded here. Nothing in it is settled.

**What the system project has.** A local rule names the system project's Priorities list by its path. `/priorities`, and its shortcut alias `/ps`, print the list without its Done section. `/priority` changes it, with `add` and its alias `new`, `move`, `top`, `link`, and `done`. `/priority <title>` adds an entry, and a bare `/priority` prints the list.

**The proposal moves these commands into `foundation` as they stand, and changes one thing.** The commands find their list by a tag, not by a path.

**The Priorities list carries the tag `[priorities]` beside `[list]`.** One list in a project carries it. The tag is the record of which file the commands work on. It is in the list itself, and is committed with it, so no path or setting is kept anywhere else. The alternative is a setting in the machine's project registry, which is per machine and outside the repository.

**When a priorities command runs:**

1. Where a list carries `[priorities]`, use it, and ask nothing.
2. Where no list is titled *Priorities*, create one, Open, tagged `[list] [priorities]`, with its log entry.
3. Where one list is titled *Priorities* and carries no `[priorities]` tag, ask whether to use it or create a new one. Tag the list selected.
4. Where more than one list is titled *Priorities*, ask which to use, or whether to create a new one, with each list an option and *Create a new list* beside them. Tag the list selected.

**The steps:**

1. Write a `foundation` rule for the priorities commands, loaded on demand. It carries the system project's commands, and the steps above for finding the list.
2. Add to the list rule that a list may carry `[priorities]`, and that one list in a project carries it.
3. Write the `/priorities`, `/ps`, and `/priority` commands, and the PRIORITY help.
4. Add a domain row for `/priority`, a row of its own for `/priorities, /ps`, and `/ps` to the shortcuts table. Amend the rule for command rows, which names each root command that has a row of its own.
5. Add *Priorities list* to the `foundation` vocabulary.
6. Compile, rebuild the plugin, run the automated tests, and check each changed compressed text with fresh agents.

**Decisions it needs:**

1. How the list is marked: a `[priorities]` tag on the list, which the agent recommends, or a setting in the machine's project registry.
2. `/priority new`: the system project makes it an alias of `add`, while `/list new` creates a list. Keep the alias, or drop it so that `new` means one thing.

## Proposal, updated — Thu Dec 3 2026

The first proposal, with the resolutions settled on 2026-12-03 applied. The engineer accepted it.

**The commands move into `foundation` as the system project has them, and find their list by a tag, not by a path.** `/priorities`, and its shortcut alias `/ps`, print the list without its Done section. `/priority` changes it, with `add`, `new`, `move`, `top`, `link`, and `done`. `/priority new <title>` and `/priority <title>` add one entry, as `add` does. A bare `/priority` prints the list.

**The Priorities list carries the tag `[priorities-list]` beside `[list]`.** One list in a project carries it. The tag is the record of which file the commands work on.

**When a priorities command runs:**

1. Where a list carries `[priorities-list]`, use it, and ask nothing.
2. Where no list is titled *Priorities*, create one, Open, tagged `[list] [priorities-list]`, with its log entry. Then carry out the command.
3. Where one list is titled *Priorities* and carries no `[priorities-list]` tag, ask whether to use it or create a new one. Tag the list selected.
4. Where more than one list is titled *Priorities*, ask which to use, or whether to create a new one, with each list an option and *Create a new list* beside them. Tag the list selected.

**The steps:**

1. Write a `foundation` rule for the priorities commands, loaded on demand. It carries the commands, and the steps above for finding the list.
2. Add to the list rule that a list may carry `[priorities-list]`, and that one list in a project carries it.
3. Write the `/priorities`, `/ps`, and `/priority` commands, and the PRIORITY help.
4. Add a domain row for `/priority`, a row of its own for `/priorities, /ps`, and `/ps` to the shortcuts table. Amend the rule for command rows, which names each root command that has a row of its own.
5. Add *Priorities list* to the `foundation` vocabulary.
6. Compile, rebuild the plugin, run the automated tests, and check each changed compressed text with fresh agents.

**Implementation:** `2026-12-03T22-25-07Z-priorities`, the implementation that builds it.

## Settled

- **2026-12-03** — `/priority new <title>` adds one entry to the Priorities list, as `/priority add` does. `/priority` followed by words that are no subcommand does the same. Where the project has no Priorities list, the command creates one before it adds the entry. **As the engineer stated it:** It creates an individual priority. A bare "/priority" with non-subcommand text does the same. If there is no underlying priorities item, then one is created.
- **2026-12-03** — The Priorities list is marked by a tag on the list, `[priorities-list]`, not by a setting in the machine's project registry. `[priorities]` could be read as a topic, on an item about priorities. **As the engineer stated it:** A tag is prefered, but I don't know whether [priorities] is specific enough. Asked which tag, the engineer selected `[priorities-list]`.
- **2026-12-03** — The updated proposal is accepted. **As the engineer stated it:** Accepted
- **2026-12-03** — Made during Implementation — Priorities, by the agent, under unattended work. A list's title is matched as *Priorities* without regard to case, and only an Open or Active list is matched. Adding `[priorities-list]` to a list is a change to its content: it takes a `Changed by` line and no log entry. `/priorities help` and `/ps help` say that the command takes no `help` and name `/priority help`. A bare `/priority` prints the list. `/priorities, /ps` has a row of its own below `/priority`, and `/ps` stands in foundation's shortcuts table.

**Concluded:** Implementation — Priorities is Completed, `local/implementations/2026-12-03T22-25-07Z-priorities.md`.

---

Authored by Scott Bellware on Thu Dec 3 2026 at 13:12:03 PT
Changed by Scott Bellware on Thu Dec 3 2026 at 14:17:40 PT
Changed by Scott Bellware on Thu Dec 3 2026 at 14:20:25 PT
Changed by Scott Bellware on Thu Dec 3 2026 at 14:21:51 PT
Changed by Scott Bellware on Thu Dec 3 2026 at 14:24:12 PT
Changed by Scott Bellware on Thu Dec 3 2026 at 14:25:07 PT
Changed by Scott Bellware on Thu Dec 3 2026 at 14:31:00 PT
