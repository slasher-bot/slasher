# Loop record — Completed list

`install.sh` changes the `## Done` heading of each list in a project to `## Completed`, so that lists already written match the list rule. The implementation record is `2026-12-05T17-16-58Z-completed-list`.

**Mode:** unattended

## 1. Actuation

**Hinge:** how the migration is run.

**Decision:** `install.sh agents-md`, run from a project's root, as the installer's other record migrations are tested. The migration runs with them, after `migrate_work_state`, on install, on refresh, and on `install.sh migrate`.

## 2. Observation

**Hinge:** what the test reads about the effect.

**Decision:** the whole text of each item, compared with its expected text. Reading the whole text shows that only the heading changed, and that the entries under it are kept.

## 3. Controls

**Hinge:** the situation the test needs.

**Decision:** two items. A list tagged `[list]` with one entry and a `## Done` section. A work item that is not a list, with a `## Done` heading of its own. The second item shows that the migration reads the tag, not the heading alone.

## 4. Implementation

**Hinge:** how the heading is found and changed.

**Decision:** direct implementation. `migrate_list_completed` follows `migrate_work_tag`: it reads the Tags line for `[list]`, then changes a line that is exactly `## Done`. A heading with other words, as `## Done items`, is not a list's section and is left as written. With the migration taken out of the installer, the test fails on the list's text.

## 5. Naming

**Hinge:** the names of the test file, its outcomes, and the function.

**Decision:** `install-list-completed.sh`, beside `install-work-tag.sh` and `install-work-state.sh`. Its outcomes are *A list's Done section is named Completed* and *An item that is not a list is not changed*. The function is `migrate_list_completed`.

---

Authored by Scott Bellware on Sat Dec 5 2026 at 09:20:04 PT
