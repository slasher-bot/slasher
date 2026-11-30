# boardwatch is on the branch content/complaint, not master, and it holds ext/hugo, whose repository slasher-hugo doesn't exist on GitHub yet, so a full refresh would fail on it. How should boardwatch be refreshed? — Skip boardwatch, selected by the operator

**Tags:** [decision]

The question, put through the selection interface:

> boardwatch is on the branch content/complaint, not master, and it holds ext/hugo, whose repository slasher-hugo doesn't exist on GitHub yet, so a full refresh would fail on it. How should boardwatch be refreshed?

The options:

- **foundation only, here** — Refresh foundation alone, on content/complaint. That is the package the Hugo package needs.
- **foundation only, on master** — Switch boardwatch to master, refresh foundation there, and switch back.
- **Skip boardwatch** — Refresh nothing in boardwatch.

The operator's answer: **Skip boardwatch**
