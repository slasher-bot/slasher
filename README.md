![Slasher](material/slasher-logo-wide.png)

# Human in the Loop Harness

The engineer decides. The agent generates. The human rules.

The engineer chooses how much the agent does on its own and how rigorous the process is. Slasher helps shape the flow of work from idea through implementation, attended or unattended, and gathers the facts and thoughts around it.

## What Slasher Offers

- **Human in the loop or unattended.** When a task starts, the engineer chooses how much autonomy the agent has. The agent tells the engineer how confident it is. The engineer chooses how rigorous the process is.
- **Skills and commands.** Skills and slash commands support each step of the work: recording ideas and decisions, planning, starting tasks, taking next steps, and reviewing what was done.
- **Design By Efferent.** The agent stops at pivotal decision points and gives the engineer options. It keeps what matters in test-driven development, without dragging its misunderstood mechanics into the era of agents.
- **Work that records itself.** Detailed event logs recorded for every step and decision about ideas, features, experiments, designs, plans, and just about every aspect of a project.
- **Plain text rules written in prose.** Rules are written in prose in text files, one rule per file. Most are pre-loaded at the start of every session. The rest load on demand, at the moment the agent needs them.
- **Project-local rules.** A project's own rules live with its code, written in prose like Slasher's, and take precedence over them. They can record a team's standards, or change how Slasher behaves.

### More

- **Content:** Authoring and editing prose content
- **Email:** The optional `imap` and `smtp` packages fetch and send mail, with credentials kept in the macOS Keychain
- **Journaling:** The engineer's own journal, which the agent reads at the start of a session. Private entries are kept outside the project.
- **Lists:** Entries kept in priority order, each able to name the record that carries its work, with a Completed section for the entries that are finished
- **Tests:** The `/test` command runs the project's tests, compliance routines, and quality checks, and reports on them
- **Packaging:** Create and deploy custom packages of custom rules. The `/package` commands list the installed packages and update them.
- **Hugo:** The optional `ext/hugo` package builds, serves, and publishes a Hugo site with the `/hugo` command
- Packages for language, testing, git, and versioning

## Working with Slasher

**Capture.** An idea or a piece of work is recorded as it comes up, as an item, with `/work`, `/item`, or `/brainstorm`. Nothing has to be acted on right away.

**Start.** When the engineer is ready, an item becomes a feature, an experiment, or content, on its own branch or worktree, with `/feature start`, `/content start`, or `/experiment start`. The engineer chooses where it runs and how much the agent does on its own.

**Work.** The agent states its plan, its approach, and its confidence, and stops at decision points for the engineer to decide. `/next` takes the next step, `/%` asks for the agent's confidence, and `/unattended` lets the agent carry on alone.

**Record.** Decisions and moves log themselves as the work goes. The engineer can add decisions, notes, and journal entries with `/decision`, `/note`, and `/journal`. All are committed with the project. Private journal entries can be saved outside the project.

**Catch up.** `/current` lists the open work, `/recent` says what was recently done and what's next, and `/work-status` reports on the work under way.

**Conclude.** `/conclude` finishes the work in the state the engineer selects. Branches are merged. `/c` commits, and `/cp` commits and pushes.

See [Commands](#commands) for the full list.

## How Slasher Works

**Autonomy.** The engineer sets the agent's autonomy and can change it at any time, from taking over completely to handing the work to the agent entirely, and everything in-between. The agent knows where the decision points are, and checks in with the engineer, stating its plan, its approach, and its confidence in doing the work on its own. As the agent comes closer to the engineer's expectations, and the engineer gets more comfortable with the agent's decisions, the engineer can give it more autonomy. At every step, the engineer can pull back on the reins or give the agent more freedom.

**Records.** The agent records its decisions and its progress in plain text committed with the project. It records them with a level of detail that the engineer chooses. Those records, along with examples of good work, are what the agent learns from. The more it has of both, the closer it comes to the engineer's expectations. Engineers can keep journals too, committed with the project like the other records, or kept separate from it.

**Process.** Slasher supports a proof-and-evidence based process, but doesn't force it on an engineer. An engineer can choose a rigorous test-driven approach for some work, and a free-form approach for other work. Slasher's most opinionated feature, Design By Efferent, is an agent-assisted variant of test-driven development adapted to agentic coding. It's opt-in, can be used only where it's needed, and can even be deactivated entirely.

**Rules and packages.** Slasher's rules are written in prose, with minimal Python and Bash scripts where necessary. Local rules can override Slasher's rules or record a team's standards. Packages are plain Git, so individuals and teams can create and share their own packages of rules and plugins. The tools Slasher uses to optimize its own rules also work on custom rules, so they consume a minimum of context. When a rules change requires a change to a project's content, Slasher runs a migration after a package update. Custom packages get the same tools. The Slasher plugin is installed from Slasher's marketplace, then hands off to plain old Git for updates and refreshes.

## Commands

Type `/help` for the full list, or `/<command> help` for an individual command.

| Command | Description |
|---|---|
| `/slasher help` | Print the help of every Slasher command |
| `/commands, /;` | Print this table |
| `/recent, /.` | Brief summary of recent work, and what's next. |
| `/current, /'` | Lists the current items, then the current features and experiments. |
| `/work-status, /ws` | The status of the work under way, or of the item, feature, experiment, or content named |
| `/conclude, /cw` | Conclude the work under way, or the item, feature, experiment, or content named, in the concluding state you select |
| `/next, /proceed` | Proceed to the next step in the current multi-step process or with the action that the agent is suggesting, or resume interrupted work |
| `/next?` | "What are we doing?" or "what's next?" The next step in the current multi-step process, or the step that has been interrupted. |
| `/item` | Items hold the project's thinking: ideas, plans, designs, notes, and work to be done, each with a state. |
| `/list` | A list holds entries in priority order, with a Completed section of the entries that are finished. Each entry may name the record that carries its work. |
| `/lists` | Lists the Open and Active lists. |
| `/feature` | A feature builds something the project needs, on its own branch or worktree, to a declared end. Features and experiments are both kinds of implementations. |
| `/features` | Lists the current features. |
| `/experiment` | An experiment tests a question on its own branch or worktree, to a declared end. Features and experiments are both kinds of implementations. |
| `/experiments` | Lists the current experiments. |
| `/content` | Content is a piece of writing, built on its own branch or worktree to a declared end. It is a kind of implementation, without the steps that serve only code. |
| `/contents` | Lists the current content. |
| `/implementation` | An implementation is a bounded piece of work on its own branch or worktree, to a declared end. These commands create one with no kind, and list the current implementations of every kind: features, experiments, content, and those with no other kind. |
| `/implementations` | Lists the current implementations of every kind. |
| `/process` | These commands move the work under way along: take its next step, or say what was done and what's next. |
| `/log` | The log records what was decided and when, and a work session record tells the story of a stretch of work. |
| `/decision` | Log a decision, tagged [decision] |
| `/note` | Record a note |
| `/notes` | List the notes |
| `/record` | These commands print or copy the path of, print, or open the most recent principal record, open or print any record by name, and open or print the last record or text worked on. |
| `/records` | The records line ends a reply that wrote a record, with the full path of the record it is about. |
| `/journal` | The journal is the writer's own record of what they think, either stored with the project or kept in a private journal. |
| `/private` | Anything given to /private is recorded only in the private directory, outside the project's repository, and is read only on command. |
| `/unrecorded` | An unrecorded session writes no record anywhere, in the project or in the private directory. The agent still answers and prints every reply, and files that are not records still change. |
| `/brainstorm` | Brainstorming records points as they are said, freeform in no order, and organizes them when the writer is done. |
| `/test` | These commands run the project's tests, or other compliance routines, quality checks, and report on them. |
| `/push, /p` | These commands commit the work and push the current branch to its remote, and never force. |
| `/commit, /c` | Commits the work on the current branch, and pushes nothing. |
| `/commit-and-push, /cp` | Commits the work, then pushes the current branch. |
| `/projects` | Lists the Slasher projects registered on this machine. The list helps move ideas, new patterns, and corrections into other projects. |
| `/release` | Presents the candidates for a package's next version, for the engineer to choose. |
| `/package` | These commands manage the installed packages: which are active, updating them, and installing Slasher. |
| `/packages` | These commands list the installed packages, update them, and act on one package. |
| `/language` | These commands work on language: reserving a word, ETE, Slasher's implementation of STE and its extensions, and clarifying language, often the agent's. |
| `/prose` | These commands review content: walk it paragraph by paragraph, suggest numbered edits, or critique it whole. |
| `/email` | These commands fetch IMAP email into the project, send a message, and list the accounts whose credentials are kept in the macOS Keychain. |
| `/clarify, /?` | Explain the previous answer again using what the agent knows of the engineer's understanding |
| `/pros-and-cons, /??` | Give each option of the agent's last question with its pros and cons |
| `/ask-again, /aa` | Repeat the agent's previous multiple-choice question |
| `/estimate-confidence, /%` | The agent's confidence of proceeding unattended from where the work stands |
| `/unattended, /!` | Carry out a request on the agent's own, after a plan is accepted |
| `/shortcuts, /sc, /:` | Print the shortcuts table |
| `/load` | Loads the rules now, without waiting for the first prompt. |

## Install Slasher

Slasher's packages are installed using `git subtree`. Each package is its own subtree, which allows the packages to be refreshed from the source.

### From the plugin marketplace

The marketplace plugin is an installer plugin that installs and initializes Slasher. The installer plugin delegates to Slasher's installation and setup scripts (see below).

In a terminal session (not Claude Code) in the project's directory, add Slasher's marketplace and install its installer plugin:

```sh
claude plugin marketplace add slasher-bot/slasher
claude plugin install slasher-install@slasher
```

Then install Slasher into the project:

```sh
claude "/slasher-install:install"
```

Where the directory is not yet a git repository, it asks before creating one.

It offers the package sets and the packages outside them, installs the ones selected, and sets Slasher's status line.

Start Claude Code once the installation is complete:

```sh
claude
```

Or, to start Claude Code with Slasher loaded:

```sh
claude "/load"
```

### Without the plugin

Install all of Slasher's packages at once from a terminal, in the project's directory:

```
curl -O https://raw.githubusercontent.com/slasher-bot/slasher/master/slasher-install
sh slasher-install
```

The `slasher-install` script installs and refreshes packages. `sh slasher-install --list` prints the package sets and the packages outside them. It optionally takes a list of names that contains either the names of packages, or a named _package set_. With no arguments it installs the default set of packages.

The script fetches the packages over HTTPS, which needs no key, since the packages are public. To fetch them over SSH instead, run it as `SLASHER_ORIGIN=git@github.com:slasher-bot sh slasher-install`. To make that hold for the package commands Claude Code runs, set `SLASHER_ORIGIN` in a shell profile, such as `~/.zshrc`. A variable set in the Claude desktop app's Environment setting does not reach those commands.

Where the project already has an `AGENTS.md`, the script asks before adding Slasher's section to it. `sh slasher-install --append-agents-md` adds it without asking.

#### Warning

Execute the install script using `sh`:

`sh slasher-install`

The file is committed as an executable, but `curl` transfers content and not file metadata. The copy it writes is not executable, whatever mode the original carries. Every other script here is invoked as itself, because every other script reaches a project by `git subtree`, which does preserve the mode.

## License

Slasher is licensed under the **Eventide Common Interest License**. It is source-available and free to use. It is not open source in the strict sense, since it does not permit modification without permission. The license text is forthcoming and will be published in `LICENSE`.

---

See [CONTRIBUTING.md](CONTRIBUTING.md) for authoring the packages themselves.
