# A Hugo command creates a progression's article file

**State:** Completed
**Tags:** [work]

A new `/hugo` command creates the new article file for a progression.

Its work is carried by the implementation `2026-12-01T06-02-33Z-hugo-new`.

## Settled

- **2026-11-30** — The command is `/hugo new <identifier>`, stated by the engineer.
- **2026-11-30** — The command is `/hugo new [<record>]`, stated by the engineer. It replaces `/hugo new <identifier>`: the argument names a record, and it is optional.
- **2026-11-30** — The record is a progression record, named as `/work-status` names one. With none named, it is the progression under way. Decided by the agent during the implementation `2026-12-01T06-02-33Z-hugo-new`.
- **2026-11-30** — The article is `content/posts/<name>.md`, where `<name>` is the progression record's name without its datetime prefix. Hugo's own `hugo new content` creates it, so the site's archetype fills it as a draft. Decided by the agent during the implementation.
- **2026-11-30** — An article file that already exists is left unchanged, and nothing is built, committed, or pushed. Decided by the agent during the implementation.

The implementation `2026-12-01T06-02-33Z-hugo-new` concluded Completed.

---

Authored by Scott Bellware on Mon Nov 30 2026 at 20:28:10 PT
Changed by Scott Bellware on Mon Nov 30 2026 at 20:30:58 PT
Changed by Scott Bellware on Mon Nov 30 2026 at 21:59:12 PT
Changed by Scott Bellware on Mon Nov 30 2026 at 22:02:33 PT
Changed by Scott Bellware on Mon Nov 30 2026 at 22:04:53 PT
