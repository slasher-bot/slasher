# Work Session — Startup symbol shortcuts

The work session started with `/load` and a question about i1, the item asking that the startup sentence name each shortcut beside its command. A gap analysis of the shortcuts found a naming mismatch, which led to `/command-table` being removed and `/commands` becoming the command. It ended with i1 built unattended, merged to `master`, and Completed.

This is the communicable record of the work session, a guided tour. The durable records it points to are the source of truth.

## 1. The gap analysis

The engineer asked for i1's gap analysis. Of 18 shortcut aliases, the startup table or its sentence showed 11.

- Five were left out because they start with a symbol: `/?`, `/??`, `/%`, `/!`, and `/:`. The plugin build skipped every name that starts with no letter.
- Four were left out because they stand for a subcommand: `/i`, `/le`, `/a`, and `/r`. The sentence names root commands only.
- The shortcuts table said `/;` stands for `/command-table`. The command table and the startup table said `/commands`.

The findings are a Settled resolution on the item.

## 2. `/commands`, rather than `/command-table`

The engineer had the shortcuts table say `/commands`. The engineer then asked for `/command-table` to be removed, and its behavior to be in `/commands`. The `/command-table` skill is gone. `/commands` prints the command table, and `/;` is its alias. The help and two rules name `/commands`. Each change has a log entry.

## 3. The symbol shortcuts

The engineer accepted a plan: name the five symbol shortcuts beside their commands, and leave the four subcommand shortcuts out, since `/:` prints them. The engineer selected a branch and a worktree, and unattended work.

- The plugin build keeps a name that starts with a symbol where the shortcuts table lists it as a shortcut alias.
- Two tests changed to expect it. The 161 automated tests pass.
- The a-command-domain-carries-its-rows-of-the-command-table rule states the change.

The implementation `2026-12-01T20-10-35Z-startup-symbol-shortcuts` merged to `master` and concluded Completed. Its branch and worktree are deleted. The item is Completed.

## Takeaways

- The startup sentence reads `/clarify (/?)`, `/estimate-confidence (/%)`, `/pros-and-cons (/??)`, `/shortcuts (/sc, /:)`, and `/unattended (/!)`.
- A shortcut alias of a subcommand is not in the startup sentence.
- `/commands` is the command that prints the command table. `/command-table` no longer exists.

## Glossary

- **symbol shortcut** — a shortcut alias whose name starts with a character that is not a letter, as `/?` or `/%`.

## Where the durable records live

- The item: `local/items/2026-12-01T07-47-38Z-the-startup-sentence-names-shortcuts-beside-their-commands.md`
- The implementation: `local/implementations/2026-12-01T20-10-35Z-startup-symbol-shortcuts.md`
- The rules changed: the a-command-domain-carries-its-rows-of-the-command-table rule, the the-command-domain-table-prints-when-the-rules-have-loaded rule, and the a-bare-slasher-offers-topics-to-learn-about rule
- The log entries for the `/command-table` removal and the shortcuts-table correction, under `local/logs/log/`

---

Authored by Scott Bellware on Tue Dec 1 2026 at 12:16:15 PT
