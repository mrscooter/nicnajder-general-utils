---
name: resolve-one-by-one
description: Walk a long answer or discussion with many points to resolve one message at a time - the course of action first, then each point, then the closer - moving on only after the user settles the current one. Use when the user invokes /ncn:resolve-one-by-one or asks to go through questions, proposals or decisions one by one. Not for code-review findings - that is /ncn:review-walkthrough.
---

# resolve-one-by-one - many points, one message each

- First message: the course of action only - the points and their order. Start on the points after the user agrees to it.
- Then one point per message, and wait. The next point comes only after the user settles this one.
- Each message stands on its own: no references to other messages, no line numbers. For a change, show the current and the proposed text together.
- Give your recommendation and end with the one question the user has to answer.
- Mark what you added beyond what the user asked for, so they can strike it.
- The user changes a point: rework it and ask again. Do not move on.
- Keep each message short: the essence, no corner cases.
- Change nothing (files, issues, pull requests) until every point is settled and the user says to apply.
- Last message: the closer - what was settled, as one list, and what happens next.
