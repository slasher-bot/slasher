# A Hugo command releases an article

**State:** Completed
**Tags:** [work]

A new `/hugo` command releases an article. It sets the article's publish date to the current date, and removes the draft marker.

Its work is carried by the implementation `2026-12-01T04-38-11Z-hugo-ready`.

## Settled

- **2026-11-30** — The command is `/hugo ready`, selected by the engineer.
- **2026-11-30** — `/hugo ready` takes the article's path from the project root, as `/hugo ready content/posts/the-cart.md`, and reads YAML and TOML front matter. Decided by the agent during the implementation `2026-12-01T04-38-11Z-hugo-ready`.
- **2026-11-30** — The publish date is the article's `date`, and its `publishDate` too where it has one, set to the current date and time to the second, with the local offset. Decided by the agent during the implementation.
- **2026-11-30** — An article that is not a draft is left unchanged, and nothing is built, committed, or pushed. Decided by the agent during the implementation.
- **2026-12-01** — The command is `/hugo stage [<article>]`, stated by the engineer, in place of `/hugo ready`: staging names the step before release, which `/hugo publish` completes. The article is optional, and with none the agent asks which.
- **2026-12-01** — The command is `/hugo commit [<article>]`, stated by the engineer, in place of `/hugo stage`. It makes no git commit.

The implementation `2026-12-01T04-38-11Z-hugo-ready` concluded Completed.

---

Authored by Scott Bellware on Mon Nov 30 2026 at 20:20:02 PT
Changed by Scott Bellware on Mon Nov 30 2026 at 20:24:53 PT
Changed by Scott Bellware on Mon Nov 30 2026 at 20:38:11 PT
Changed by Scott Bellware on Mon Nov 30 2026 at 20:41:02 PT
Changed by Scott Bellware on Tue Dec 1 2026 at 09:58:42 PT
Changed by Scott Bellware on Tue Dec 1 2026 at 10:52:51 PT
