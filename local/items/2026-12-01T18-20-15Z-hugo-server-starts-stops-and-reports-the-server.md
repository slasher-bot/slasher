# `/hugo server` starts, stops, and reports on the Hugo server

**State:** Progression
**Tags:** [work]

**As the engineer stated it:** The "/hugo start" command should be changed to "/hugo server start", and the "/hugo stop" command should be changed to "/hugo server stop". "/hugo server status" says whether it's running, and prints the host address (including the port). If the command entered is "/hugo server", the server is started unless it's already running. If the server is already running, "/hugo server" does "/hugo server status". If necessary, the selection UI is used to clarify the intent of "/hugo server"

When this item was written, `/hugo start` and `/hugo stop` ran and ended the server, with the shortcut aliases `/hstr` and `/hstp`. The work item `2026-12-01T17-54-09Z-hugo-start-starts-a-progression-and-creates-its-article` gives `/hugo start` a different use.

Its work is carried by the implementation `2026-12-01T19-49-36Z-hugo-server`.

---

Authored by Scott Bellware on Tue Dec 1 2026 at 10:20:15 PT
Changed by Scott Bellware on Tue Dec 1 2026 at 11:49:36 PT
