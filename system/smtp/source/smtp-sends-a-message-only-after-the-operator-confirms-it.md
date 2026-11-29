# Smtp sends a message only after the operator confirms it

**Trigger:** When the operator asks for an email to be sent, as with `/email send`

**`/email send <name> <message-file>` sends the message in the file through the account with that name.** The account is the Keychain item the `imap` package stores, so one credential serves the fetch and the send. The act is the package's `send.py`, run from the project root: `slasher/system/smtp/send.py <name> <message-file>`, or `system/smtp/send.py` where the project has no `slasher/` directory. Where the name or the file is missing, ask for it through the free-text option.

**Every send waits for the operator's confirmation.** Before running `send.py`, read the message file and show the account's name and the message's From, To, Cc, Bcc, and Subject lines, and the first lines of its body. Where the file has no From line, show the account's login as the From, as the send adds it. Then ask through the selection interface, with the options *Send* and *Do not send*. Run `send.py` only on *Send*. A confirmation covers one message, once. A message sent again is confirmed again, and unattended work does not skip the confirmation.

**Report the result as the script prints it.** It names the recipients and the SMTP host. Where the script fails, report its message, and do not run it again on your own.

**As the operator stated it:** After smtp sends a message, summarize it

**After a send succeeds, summarize the message sent:** its recipients, its subject, and its gist in a sentence or two, read from the message file. Where the send fails, summarize nothing.

**A credential never passes through the chat.** The `imap` package's email-fetches-the-accounts-named-and-lists-them-without-credentials rule holds here too. The agent does not ask for a credential, read one aloud, or print one. Where the operator asks to store one, give them the `credential.sh write` command to run in their own terminal.

**Why:** a message sent cannot be taken back, and it reaches people outside the project. Receiving changes only the project's own files. That difference is why sending is a package of its own, and why each send waits for the operator, even where the agent works unattended.

**How to apply:** on `/email send`, read the message file, show its account and headers, and ask *Send* or *Do not send*. On *Send*, run `send.py` from the project root, report what it printed, and summarize the message sent.

## History

Until Sun Nov 29 2026 this rule was named smtp-sends-a-message-only-after-the-engineer-confirms-it. The person it names is the operator where no kind of work applies.

Until Sat Nov 21 2026 a send reported only what the script printed. The engineer asked that the message sent be summarized.

Until Sun Nov 15 2026 the command was `/smtp send`, the smtp package's own. The engineer moved it under `/email`, as `/email send`, and removed `/smtp`.

Related:

- the `imap` package's email-fetches-the-accounts-named-and-lists-them-without-credentials rule — the credential rule this package shares
- the `foundation` package's present-every-prompt-to-the-operator-through-the-selection-ui rule — the confirmation is a selection

---

Authored by Scott Bellware on Fri Nov 13 2026 at 00:24:04 PT
Changed by Scott Bellware on Sun Nov 15 2026 at 15:25:32 PT
Changed by Scott Bellware on Fri Nov 20 2026 at 18:44:03 PT
Changed by Scott Bellware on Sun Nov 29 2026 at 10:20:30 PT
