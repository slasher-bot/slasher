# The Hugo package doesn't load because the published foundation package still has the old rule loader and plugin assembler, which only read packages directly under slasher/system/. The changes that read ext/hugo are on master here, but foundation hasn't been republished since. Publish foundation from master now (compile, subtree split, push to slasher-bot/foundation)? — Publish foundation, selected by the operator

**Tags:** [decision]

The question, put through the selection interface:

> The Hugo package doesn't load because the published foundation package still has the old rule loader and plugin assembler, which only read packages directly under slasher/system/. The changes that read ext/hugo are on master here, but foundation hasn't been republished since. Publish foundation from master now (compile, subtree split, push to slasher-bot/foundation)?

The options:

- **Publish foundation** — Compile, split system/foundation, and push it to slasher-bot/foundation.
- **Something else — say what to change** — Don't publish now.

The operator's answer: **Publish foundation**
