# Progression becomes implementation

**Implementation replaces progression as the name of a bounded piece of work on its own branch, and its file is an implementation record.** The work item `2026-12-14T19-55-36Z-rename-progressions-to-implementations` asks for the change, and the implementation `2026-12-14T19-59-29Z-progressions-to-implementations` carries it out.

## Source and destination

- **Source:** *progression*: the directory `progressions/`, the item state `Progression`, the `Progression branch:` line, an item's `Progression:` line, the title `Progression — <name>`, the tag `[progression]`, and the rule, script, and command names that say *progression*.
- **Destination:** *implementation*: the directory `implementations/`, the item state `Implementation`, the `Implementation branch:` line, an item's `Implementation:` line, the title `Implementation — <name>`, the tag `[implementation]`, and the same names with *implementation* in place of *progression*.
- **Not moved:** the prose of the records, their file names, and the names of git branches, as `progression/<subject>`. Journal entries keep the writer's words. *Implementation* keeps its second sense, the code that satisfies a test.
- **Repositories:** this one, the component repositories it publishes to, and each Slasher project that installs `foundation`. No Slasher project is named here.

## Increments, in order

1. On `implementation/worktree/progressions-to-implementations`: `install.sh` gains `migrate_implementations`, and `migrate_progressions` is suspended, since it would move `implementations/` back. The scripts read `implementations/` and the `Implementation branch:` line. The rules, the vocabularies, the skills, their help, and the README say *implementation*. `/progression` and `/progressions` are removed.
2. This repository's records are conformed with the same mechanical forms, on the branch.
3. The implementation completes, and the branch merges to `master`.
4. The packages are compiled and published from `master`, following `CONTRIBUTING.md`.
5. Each Slasher project updates its packages. The update runs the migrations with the installer it just pulled, and `migrate_implementations` conforms the project's local directory.

## What the migration changes in a Slasher project

- `progressions/` moves to `implementations/`, only where `implementations/` is absent. A clash is reported and left alone.
- In every record but a journal entry: the path `progressions/` becomes `implementations/`, the `Progression branch:` line becomes `Implementation branch:`, an item's `**State:** Progression` and `**Progression:**` lines become `Implementation`, the title `# Progression — ` becomes `# Implementation — `, and the tag `[progression]` on a `**Tags:**` line becomes `[implementation]`.

## What holds in between

- Until a Slasher project updates its packages, it reads the rules that say *progression*, and its records say *progression*. The two agree.
- A project that updates the packages runs the migration in the same update, so its rules and its records change together.
- A project that installed `foundation` before 2026-11-20, and never ran `migrate_progressions`, still holds `implementations/` and the `Implementation` forms. Those are the destination's forms, and nothing moves.

## What happened

- `migrate_implementations` and its six tests are in place. `migrate_progressions` and its tests are removed.
- The rules, the scripts, the skills, and the README are conformed on the branch.

---

Authored by Scott Bellware on Mon Dec 14 2026 at 12:04:50 PT
