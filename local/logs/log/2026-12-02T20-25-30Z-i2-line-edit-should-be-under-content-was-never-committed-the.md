# i2, "Line edit should be under content", was never committed. The items rule says an item is never deleted: its state changes and the file stays. How should i2 be removed? — Delete both files, selected by the operator

**Tags:** [decision]

The question, put through the selection interface:

> i2, "Line edit should be under content", was never committed. The items rule says an item is never deleted: its state changes and the file stays. How should i2 be removed?

The options:

- **Delete both files** — Delete the item and its log entry. They were never committed, so the repository keeps no trace of them.
- **Mark it Abandoned** — Keep the item, change its state to Abandoned, and write a log entry for the change. It no longer appears in /current.

The operator's answer: **Delete both files**
