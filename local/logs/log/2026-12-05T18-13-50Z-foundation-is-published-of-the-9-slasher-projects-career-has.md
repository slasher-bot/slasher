# foundation is published. Of the 9 Slasher projects, career has an uncommitted change to a tracked file, its item "career-website". A package refresh refuses to run while a tracked file is changed. rcc holds only untracked files, which do not block the refresh. How should career be handled? — Stash, refresh, restore, selected by the operator

**Tags:** [decision]

The question, put through the selection interface:

> foundation is published. Of the 9 Slasher projects, career has an uncommitted change to a tracked file, its item "career-website". A package refresh refuses to run while a tracked file is changed. rcc holds only untracked files, which do not block the refresh. How should career be handled?

The options:

- **Leave career out** — Refresh the other 8 projects. career keeps the previous foundation, and its changed item is not touched.
- **Stash, refresh, restore** — Set career's change aside with git stash, refresh it, then put the change back. The change stays uncommitted.

The operator's answer: **Stash, refresh, restore**
