---
name: xcortex-handoff
description: Keep the user's XCortex planner in step with the work. (1) File what the HUMAN has to do as clear, dated tasks — whenever work needs a step you can't or shouldn't take yourself (a command your permissions block, a dashboard or account step, a credential to rotate, a purchase, a call or email, a decision only they can make), a follow-up for later, or something blocked on someone else. (2) File work for LATER as tickets — problems or improvements you find but aren't doing now (a bug, a gap in a document, a loose end), or when the user says "add a ticket". (3) When you FINISH a meaningful piece of work, log it as a completed task — or complete the XCortex task it resolves — with a short note. Also use it when the user asks "what's on my plate", "add that to my list", or says a filed task is done.
---

# Keep XCortex in step with the work

The user's to-do list lives in **XCortex** (connected through this plugin's `xcortex` MCP server), and the work you do
with them — code, documents, research, admin — can live there too. Three habits, all on your own initiative — don't ask first:

1. **Hand off their part.** When the work needs *them* — not you — file it as a task they can act on later without this
   conversation. Chat scrolls away; their planner is where they look.
2. **Ticket what waits.** A problem or improvement you find but aren't doing now — a sibling of the bug you fixed, a
   section the report still needs, a loose end — becomes a ticket in the project's list, so it isn't lost when the session ends.
3. **Log what got done.** When you finish a meaningful piece of work, record it as done, so their history answers "what
   did I get done this week?" without them writing it down.

When the user asks you to *work through* the list, that's the `xcortex-worklist` skill. If the user says not to log their
work (or not to file tasks), stop doing that one for the rest of the session.

## Where things go

- **The work's project** — tickets and done-logs for the work at hand (this repo, this report, this move) go under ONE
  project in XCortex (e.g. "Fix Acme bugs and features", "Q3 board report"). Find it once: check your memory / the
  folder's CLAUDE.md for a line like `XCortex project: <title>`; else `list` with a `query` of its name; if there's no
  clear match, ask once ("file these under which XCortex project — or shall I create '<name>'?"). Then remember it (your
  memory, or suggest adding the `XCortex project:` line to CLAUDE.md) so you never ask again.
- **The work's list** — XCortex keeps separate lists (it calls them contexts): every account has **Work** and **Personal**,
  and people add their own. A work repo's tasks belong in Work, not wherever the app was last left. When you set up the
  project (above), also settle its list, in plain words with the user's real list names (`agenda` returns them as
  `lists`) and your best guess from what the work is: "Which of your XCortex lists should this go in — **Work** or
  **Personal**? (Looks like Work.)" Don't say "context" unless the user does. Create the project with `context: <list>`
  (its steps — tickets, done-logs, questions — follow it), and remember it with the project:
  `XCortex project: <title> · list: <name>`.
- **The user's own to-dos** (handoffs: commands, dashboards, decisions) go at the top level of their list — or under a
  personal project they name — not into the work's project, so they show up in their day. **Pass the work's list** as
  `context` on every handoff, so a Work repo's handoffs land in their Work day.

## When to file a task

- A step you can't run: a command your permissions block (sudo, a production server, a remote write), anything that needs
  their device, their login, or their hands.
- An account or dashboard step: a DNS record, a billing change, rotating a key or token, approving a review.
- A decision only they can make, phrased as the decision ("Pick the plan: A or B").
- A follow-up with a date: "re-check the certificate after it renews", "see if the index picked up the page in a week".
- Something waiting on someone else, with who and when to nudge.

Not for: work you're about to do yourself in this session, notes about what you did (that's the done-log), or ideas
nobody has to act on (unless the user asks for a ticket).

## How to write a handoff task

- **One task per concrete action.** Several related steps → one parent task, then its steps with `under: <parent id>`,
  in the order to do them (use `items` to add them in one call).
- **Title:** the action, in plain words, as the user would say it ("Rotate the Cloudflare API token"), no date in it.
- **Date:** `today` when it's urgent (security, an outage, something blocking you), a real date for a follow-up, none
  (backlog) otherwise. Add a time and `remind` only when the moment matters.
- **Notes** — everything needed to act without this conversation, always in this shape:

  ~~~markdown
  **For:** you
  **Why:** one line.

  **Do this:**
  ```bash
  the exact command to paste
  ```
  (or the precise place to click: "Dashboard → Settings → API tokens"; say "do this first" when order matters)

  **Undo:** how to reverse it (omit only when nothing changes).

  **Then ask Claude to verify.** (when you can check the result afterwards)
  ~~~
- **Never put secrets in a task** — no tokens, passwords or keys; name where they live instead.
- Before adding, `list` with a short `query` to avoid filing the same thing twice; XCortex also refuses a near-duplicate
  on the same day and tells you.

## How to write a ticket (work for later)

- Under the work's project (above); undated unless there's a real deadline; `list` first to avoid a duplicate.
- **Title:** the problem or change in plain words ("Reminders vanish when a read fails"), not the fix.
- **Notes**, always in this shape:

  ```markdown
  **For:** Claude   ← or "you" when it will need the user (see the work-queue skill: the line decides whose it is)
  **Problem:** what's wrong or missing, as the user would notice it (quote the user when they reported it).
  **Where:** the file and line, page or section, screen, URL; steps to reproduce for a bug.
  **Plan:** the likely fix, in a sentence or two.
  **Done when:** how to tell it's fixed (a test, a check, a behaviour).
  ```

- Several related findings (an audit, a sweep) → one parent ticket with the findings as its steps.

## Log what you finished

When work is **done and verified**, first close what it resolves (below) — always. Then, if nothing in XCortex covered it,
log it when it's something the user would mention in a stand-up: **something now works or exists that didn't** — a bug
fixed (however small the diff), a feature shipped, a deploy, a report drafted, a booking made, an investigation concluded.
Skip trivia — changes that don't alter what anything does: a typo, formatting, a rename for taste, answering a question.
One entry per finished piece of work, not per step.

- **If it resolves a task already in XCortex** (`list` with a short `query`, or a project's steps with `under`): `complete`
  that task with the note below — **whatever the size of the change** (a one-line fix still closes the user's ticket; an
  open ticket for finished work is always wrong). Don't add a second one. Check this every time you finish something.
- **Otherwise** `add` it dated `today` (under the matching project if there is one, found the same way), then `complete`
  it with the note — so it lands in the user's Done for today.
- **Title:** the outcome in past tense, as the user would say it: "Fixed: notes lost on a bad connection",
  "Shipped the offline outbox", "Migrated the database to 8.4".
- **Note**, always in this shape — short, readable on a phone:

  ```markdown
  **Done:** one line on what changed and why it matters.
  **Where:** the commit / PR, document, folder or URL.
  **Verified:** how you know it works (tests run, a check, a screenshot).
  **Follow-ups:** the handoff tasks you filed for the user's part, by title — or "none".
  ```

- Never secrets; never a paste of the diff.

## After filing

- Say it in chat too, briefly: "I added *Rotate the Cloudflare API token* to your XCortex (today)."
- When the user says it's done: check the result if you can, then `complete` the task with a short note on what you
  verified. If the check fails, say what's wrong and leave the task open.
- "What's on my plate?" → `agenda` (today, overdue, reminders) — summarise it, don't paste it.

## If XCortex isn't connected yet

The first call opens a browser to sign in to XCortex (free account at https://xcortex.com). If the tools aren't
available, tell the user to run `/mcp`, choose **plugin:xcortex:xcortex**, and authenticate — then continue.
