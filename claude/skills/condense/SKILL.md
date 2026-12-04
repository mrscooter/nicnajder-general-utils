---
name: condense
description: Shorten a text for its reader without losing what that reader needs, in one of two modes - for a human (same understanding from a clearer, lighter text) or for an AI agent (every operative fact kept, everything else removed). A text that is already dense is left alone. Use when the user invokes /ncn:condense or asks to condense, tighten, shorten or cut the fluff from a text, document, issue, prompt or section.
---

# condense - shorter for the reader it is meant for

Length is not the goal. If the text is already dense, say so and change little or nothing.

## Pick the mode

The user names it ("for human", "for agent"). Otherwise take it from who reads the text: issue summaries, docs, messages are for humans; prompts, skills, rule files, agent notes are for agents. A document with both kinds of section gets each mode where it applies. Unclear: human.

## For a human

The test: after reading, they hold the same picture in their head.

- Keep the story, the decisions with their reasons, and the caveats that change what the reader does or expects.
- Drop repetition, preamble, recaps, hedges, filler, and what this reader already knows.
- Drop exotic detail too: rare edge conditions and technical add-ons that bury the point. People learn more from less, well ordered.
- Reshape for scanning: lists for enumerations, tables for comparisons, the most important first.
- Keep it readable: full sentences, no invented abbreviations, no symbols for words.

## For an AI agent

The test: it can act exactly as it could from the original.

- Keep every operative fact: names, paths, numbers, commands, conditions, edge cases, decisions and what was rejected. Exact strings stay exact.
- Drop everything else: narrative, motivation that changes no action, politeness, emphasis, repetition, explanations of the obvious.
- Compact phrasing, lists and tables are fine as long as nothing becomes ambiguous.

## Both modes

- Code blocks, quotes and anything to be copied stay verbatim. Change no meaning and no level of certainty. Add nothing.
- Answer with the condensed text, the size before and after, and what was left out that someone might want back (in human mode: the exotic details).
- Edit a file, issue or document in place only when the user names it as the target.
