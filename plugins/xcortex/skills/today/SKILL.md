---
name: today
description: Show the user's day from their XCortex planner — today's tasks, what's overdue, reminders and goals — as a short summary.
when_to_use: The user asks what's on their plate, their day, their to-do list, or what they still have to do.
---

# What's on my plate

Call the XCortex `agenda` tool (no day = today; pass a day if the user named one) and summarise it in a few lines:

- what's **overdue** first (with how long), then **today's** tasks in time order, then anything due-ish;
- mark the ones that came from this kind of work (tasks with commands or "ask Claude to verify" in their notes) so the
  user can knock them out together — and offer to check any they've already done;
- goals only if one is slipping.

Don't paste the raw tool output. If the user picks a task they've finished, verify it when you can and `complete` it
with a short note. If XCortex isn't connected, say: run `/mcp`, choose **plugin:xcortex:xcortex**, and authenticate.
