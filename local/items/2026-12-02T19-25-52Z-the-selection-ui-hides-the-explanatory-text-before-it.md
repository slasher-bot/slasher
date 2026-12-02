# The selection interface hides the explanatory text printed before it

**State:** Resolved
**Tags:** [problem]

**As the engineer stated it:** The selection UI is hiding/replacing the explanitory text after the explanitory text is presented

When this item was written, the present-every-prompt-to-the-operator-through-the-selection-ui rule had the agent print every option in full in the chat, then put the selection in the same response. Claude Code's own description of the selection interface says that, while a question is open, the operator may see only the question, and not the text written earlier in the same turn.

## Findings, 2026-12-02

- Two things hide the text, and either is enough.
- **Focus mode.** This Claude Code session runs with focus mode on. In focus mode, the operator sees only the last text of each response. Text written before a tool call in the same response is not shown, and the selection interface is a tool call. So the options printed before a selection are written but not shown, under focus mode, whatever the selection does.
- **The open question.** Claude Code's description of the selection interface says that, while a question is open, the operator may see only the question, not the tool results or the text written earlier in the turn. The description tells the agent to make each question stand on its own, and to say briefly in it what it depends on.
- The present-every-prompt-to-the-operator-through-the-selection-ui rule's *Options in the chat* passage asks for the opposite arrangement: the options in full in the chat, then the selection in the same response with labels of a few words and no preview. Under either cause, the part the operator sees is the part the rule keeps small.
- What the operator does see: the question's own text, each option's label and description, and a preview where an option has one. A preview is shown only for a single-select question, beside the options.

## Resolution, 2026-12-02

The present-every-prompt-to-the-operator-through-the-selection-ui rule now has the selection carry the explanation. An explanation, or a whole code example, that does not fit the selection ends a response on its own, and the selection comes in the next. No option takes a preview.

---

Authored by Scott Bellware on Wed Dec 2 2026 at 11:25:52 PT
Changed by Scott Bellware on Wed Dec 2 2026 at 11:28:24 PT
Changed by Scott Bellware on Wed Dec 2 2026 at 11:48:46 PT
