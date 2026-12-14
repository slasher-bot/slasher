# The installer's migration of implementations/ to progressions/ is suspended

**Tags:** [suspended]

`migrate_progressions` moved a Slasher project's `implementations/` to `progressions/`. Implementation now replaces progression, so it would move the directory back, and `migrate_implementations` takes its place. What it cost: a project that installed `foundation` before 2026-11-20 and never ran it keeps `implementations/` and the Implementation forms, which are now the destination's forms, so nothing is lost. Its seven tests are removed, with the file-names migration they covered: log entries renamed for the Progression state keep their names.
