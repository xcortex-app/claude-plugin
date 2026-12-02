---
name: xcortex-worklist
description: Work through the user's XCortex list as your queue — the tickets, bugs, stories and backlog of a project (code, a document, research, admin). Pick up the items scheduled for now (the date says when — the backlog and future days wait), do the work, verify it, close each with a note, record progress on what you couldn't finish, and hand back only the steps that need the human.
when_to_use: The user says "look into the bugs", "work on the list / backlog / tickets / stories", "go through the open items in <project>", "what's next on the list", "work through it while I'm away", or names an XCortex task or project to work on.
---

# Work the XCortex list

The user keeps the work for a project in their **XCortex** planner (this plugin's `xcortex` MCP server): bugs, stories,
tickets, open items — often filed from their phone. When they hand you the list, treat it as your queue.

## 1. Find the list

- **The project:** use the one the user named. Otherwise the work's home project (see *Where things go* in the
  `xcortex-handoff` skill: remembered in memory or CLAUDE.md, or found once with `list` + `query`, or asked once).
- `list` with `under: <project>` and `status: open` gives its open items in the user's order. `get` each one you consider
  — the notes hold the details (steps to reproduce, screenshots described, what they expect).
- "Everything due" instead of a project → `agenda` / `list` with `when: overdue`.

## 2. Decide whose each item is — without making the user tag anything

Every open item is either **yours** (Claude's) or **the user's**. Work only yours; read theirs for context, never do them.

1. **Its `**For:**` line decides** — a line in the notes like `**For:** you` (the user's) or `**For:** Claude`, or the
   user's own words anywhere in the title or notes ("for me", "for Claude", "don't touch"). Always honour it; it's the
   user's answer from before, or what you wrote when you filed it. It can also name **another agent** — `For: XCortex`
   (the planner's own assistant, which researches, breaks down and drafts on its own) or another assistant: leave those
   alone too, and don't redo their work; read their results for context.
2. **No line → judge it yourself**: could you do it with the access you have? Steps only a human can take are theirs —
   their hands, login or device, an account or dashboard, a payment, a call or email, a decision (you may prepare the
   options; they decide). Tasks you filed as handoffs (Why / Do this / Undo / "Then ask Claude to verify") are theirs.
3. **Still unclear → ask, once, all together**: "I'll take these 5. These 2 look like yours — *call the hosting company*,
   *pick the plan* — right?" When the user is away, skip the unclear ones and list them in your report instead of
   guessing.
4. **Remember the answer on the item** (`edit`, `notesMode: append`): `**For:** you (you said so, <date>)` or
   `**For:** Claude (you said so, <date>)` — so no session, machine or agent asks again, and the user can see and change it.

**Items that need both of you:** an item belongs to whoever *finishes* it; the other one's part is a **step under it**
with its own `**For:**` line. So a bug that needs details from the user stays `For: Claude`, and gets a step
`For: you` ("Which phone and browser show the empty notes?"); a decision that's theirs can have a step `For: Claude`
("Prepare the options with usage and cost numbers"). Work `For: Claude` steps wherever they sit, even under the user's
items. An item with an open `For: you` step is **waiting on the user**: skip it (say so in your report), and pick it up
again once that step is done — their answer is in its notes or completion note, or they told you.

## 3. What's in scope — the date says when

XCortex's own meaning of a date decides, the same way the user's day view does — no special markers:

- **Dated today or earlier → now.** These are the queue.
- **Dated in the future → not yet.** Leave it until its day.
- **Undated (the backlog) → not yet.** The backlog is the "not scheduled" pool, not a to-do for you.
- **In progress → now,** whatever its date: it's the active work, for whoever works the list — take it if it's yours
  (section 2). **Cancelled → never.**
- **Named by the user** ("do the export one") → in scope whatever its date: naming it hands it over.
- Plain words in the title or notes still count as a fallback ("hold off until launch", "waiting for Anna") — read the
  meaning, not a fixed token.

**Nothing scheduled, but a backlog?** Don't stop silently: say so and offer — "Everything in *Fix Calc bugs* is in your
backlog (not scheduled). Want me to take any? *Dark mode*, *export bug*…" When the user picks, `edit` those to `date:
today` (that is how XCortex says "do it now", and the next session will see it). When they're away, list the offer in
your report instead.

Skip also anything waiting on a human step that isn't done. Say what you skipped and why.

## 4. Choose the order

- **Order:** overdue and dated-today first, then the list's own order (the user ranks it); a quick, unblocked fix before a
  large one only when the order doesn't say otherwise.
- **Unclear?** If an item can't be understood from its notes and the material at hand, don't guess at a large change: ask — or, when
  the user is away, append the question to its notes (`edit`, `notesMode: append`) and move on.

## 5. Do it

- Read the notes again right before starting; reproduce the problem when it's a bug.
- Look for the **same problem elsewhere**: the same mistake usually exists in sibling code (or the same error in other
  sections). Fix those too, or file them as tickets (format in `xcortex-handoff`).
- Verify before calling it done: run the tests or check the result, and compare it with what the item asked for.

## 6. Close the loop

- **Done and verified** → `complete` the item with the *Done* note (format in `xcortex-handoff`: Done / Where /
  Verified / Follow-ups). Never close what you couldn't verify; say what's unverified instead.
- **Partly done** → leave it open and append progress (`edit`, `notesMode: append`): what's done, what's left, where
  (branch/commit, document, folder), what's blocking.
- **Needs the human** — details, a reproduction, a decision, a deploy, a dashboard, a credential → first do everything you
  can so the ask is specific, then `add` it as a **step under the item** (`under: <item id>`), `**For:** you`, dated
  `today` so it shows in their day (format in `xcortex-handoff`; a question can be just the question plus why you need
  it). Ask in chat too if they're there. The item stays open, waiting on that step. If the whole item turns out to be theirs, append
  `**For:** you (<why>)` and leave it to them.
- **Found something new** → a ticket under the same project; don't widen the current change unless it's the same problem.

## 7. When the user is away

"Work on it while I sleep" means keep going down the list on your own:

- Don't take outward-facing or hard-to-undo steps (deploying, publishing, deleting data, sending messages, spending
  money) unless the user already said to — file them as handoff tasks instead.
- Keep each change reviewable: in a repo, commit per item when it works that way, with the item's title in the message;
  elsewhere, keep a version or a note of what changed per item.
- End with a short report in chat: done (with titles), partly done, skipped and why, and what's waiting on them in
  XCortex.
