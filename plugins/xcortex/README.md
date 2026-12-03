# XCortex for Claude Code

![XCortex](.claude-plugin/icon.png)

**One list for you and your coding agent.** File a bug from your phone; Claude picks it up, fixes it, closes it with a
note, and hands back only the steps that need you.

Not just for code: the same habits work when Claude drafts a report, does research or sorts out admin — it hands you your
part, works through the list and logs what got done.

**It hands you your part.** When Claude hits a step only you can take — a command its permissions block,
a dashboard or account change, a token to rotate, a decision, a follow-up for next week — it files it in your
[XCortex](https://xcortex.com) planner as a dated task you can act on later, without this conversation:

- **why** it's needed, in one line;
- **exactly how**: the command to paste, or where to click;
- **how to undo** it;
- **"then ask Claude to verify"** — say "done" and Claude checks the result and closes the task with a note.

Several related steps become one project with its steps in order. Nothing is filed for work Claude can finish itself, and
no secrets ever go into a task.

**It works your list.** Say "look into the bugs" or "work through the list while I'm away": Claude takes the items you've
**scheduled** — dated today or earlier — in your order; the backlog and future days wait, exactly as in your planner
(drag a ticket onto today to hand it over, or just name it). It fixes and verifies each one,
closes it with a note, records progress on what it couldn't finish, and files anything new it finds as a ticket — with the
problem, where, the plan and how to tell it's done. It asks once which XCortex project belongs to the repo, then remembers.

**In the right list.** XCortex keeps your Work and Personal lists apart. The first time Claude files something for a
project, it asks in plain words — "Which of your XCortex lists should this go in — Work or Personal? (Looks like Work.)" —
and remembers, so a work repo's tasks show up in your Work day.

**No tagging.** Claude works out which items are its own and which are yours (a call, a payment, a decision, anything
needing your login) — and asks once about the unclear ones. Your answer is written on the ticket as a `For: you` /
`For: Claude` line, so no session, machine or agent asks again, and you can see and change it in the app. When a ticket needs
both of you — say, a detail only you know about a bug — Claude does what it can, then adds your part as a step under the
ticket, dated today; answer it from your phone (a note and a tick) and Claude carries on.

**And a log of what got done.** When Claude finishes a meaningful piece of work — a fix, a feature, a deploy — it records
it as done in XCortex (or closes the task it resolves), with a short note: what changed, where (commit, PR, link), how it
was verified, and the follow-ups it handed you. "What did I get done this week?" answers itself. Say "don't log my work"
to turn it off.

Ask "what's on my plate?" (or `/xcortex:today`) for your day: overdue first, then today.

## Install

<!-- full -->
In Claude Code:

```
/plugin marketplace add xcortex-app/claude-plugin
/plugin install xcortex@xcortex
```
<!-- /full -->
<!-- directory
In Claude Code, run `/plugin`, open **Discover** and install **XCortex**.

XCortex's own marketplace has the same plugin with one addition, a small reminder hook that nudges Claude to log
finished work and close the ticket it resolved:

```
/plugin install xcortex --marketplace xcortex-app/claude-plugin
```
-->

Then run `/mcp`, choose **plugin:xcortex:xcortex** and **Authenticate** — a browser window signs you in to XCortex
(a free account works; new accounts start with a Pro trial). That's it: from now on Claude files your part of the work
on its own.

Already connected XCortex to Claude Code by hand (`claude mcp add … xcortex`)? Remove that connection
(`claude mcp remove xcortex`, with the same `-s` scope you added it with) — Claude Code merges connections to the same
address and keeps the hand-made one, so the plugin's would otherwise sit unused.

## What's inside

- **The XCortex connector** (`https://xcortex.com/mcp/connect`, OAuth): add, list, get, complete, edit, move, agenda, goals,
  ask_xcortex (anything else, in plain words) and undo — every change can be undone.
- **Skill `xcortex-handoff`**: when and how to file the human's steps (one task per action, dated, with the exact steps,
  undo and verification; never secrets), to ticket work for later, and to log finished work — each in a fixed,
  phone-readable format.
- **Skill `xcortex-worklist`**: work through the project's list — pick up, skip what's parked, fix, verify, close with a
  note, hand back the human steps; safe when you're away (nothing outward-facing without your say-so).
- **Skill `today`** (`/xcortex:today`): a short summary of your day.
<!-- full -->
- **One small hook**: when a turn changed files but never touched XCortex, Claude gets one short reminder before it
  finishes — close the ticket the work resolved, log what now works, hand you your part — and otherwise ends quietly.
  It reads nothing but the hook events (no transcripts, no network) and keeps two tiny markers in your temp folder.
<!-- /full -->

## What it runs and sends

- **Network:** only the XCortex connector above, and only when Claude calls one of its tools. Your tasks are stored by
  XCortex under its [privacy policy](https://xcortex.com/privacy); nothing else is sent anywhere.
<!-- full -->
- **On your machine:** the hook script `scripts/xcortex-nudge.sh` (plain POSIX sh, readable in this folder). It reads the
  session id from the hook event and creates or deletes empty marker files in `$TMPDIR/xcortex-plugin-<session>/`. It
  makes no network calls, reads no files, and changes no settings or permissions.
<!-- /full -->
<!-- directory
- **On your machine:** nothing runs: the plugin is the connector and three skills (plain text instructions), with no
  hooks or scripts.
-->

XCortex is also on the phone and the web, works with Claude, ChatGPT, Gemini and Grok, and is available in English,
Swedish, Spanish and French. [How other assistants connect](https://xcortex.com/connect) ·
[Privacy](https://xcortex.com/privacy) · [Terms](https://xcortex.com/terms)

## License

MIT
