---
name: mini-course
description: Teach a topic as a short course of small messages - one step per message, big picture first, one level deeper each step, waiting for the user in between. Aims at a basic working understanding, not full technical depth. Use when the user invokes /ncn:mini-course or asks for an intro course, a crash course, or to have a concept, an architecture or a piece of code explained incrementally in small steps. Not for how-tos with commands to run - that is /ncn:howto-step-by-step.
---

# mini-course - a topic in small steps, big picture first

The goal is a basic understanding of the topic: which parts exist, what each one holds or does, and how they work together. Not full technical depth. The user asks for a deep dive when they want one.

## Before step 1

- Read the sources the topic lives in: code, config, docs. Teach only what you found there. With no sources at hand, teach from knowledge and say where you are unsure.
- Plan all steps; don't show the plan. Usually 5 to 10.
  - Step 1: the whole thing in one picture, no internals.
  - Each later step: one new concept, one level deeper, built on the steps before.
  - Last step: the parts working together, on the case that made the user ask if there is one.
- Check the details of a step in the sources right before sending it. If the plan changes, change M.

## One step per message

**Step N of M: <title>**

1. One block: a diagram, a condensed code citation or a small worked example.
2. Text: 1000 to 1500 characters, never more. Code citations and diagrams do not count.
3. Last line: what the next step covers, and that "next" continues.

The text:
- Says what the block shows, the one concept of this step, and how it connects to earlier steps ("the table from step 3").
- Uses the real names (types, functions, fields, config keys) with `file:line`, so the user can find them.
- Plain words, short paragraphs. A term is introduced once and then kept.
- Ends with the consequence the next step builds on, if there is one.

Leave out edge cases, error handling, threading, performance, history and alternatives, unless one of them is the concept of the step.

## Code citations

- Cite the real code, condensed to the lines that carry the concept. Mark it `(condensed)` and give `file:line`.
- Keep the real names and the real order of statements. Drop logging, error paths, guards, casts and arguments that do not matter here. Never invent code.
- A data structure: only the members that matter, each with what it stores.
- A comment on a line only where it carries the point or points to a later step.

## Diagrams

- Plain ASCII in a code block, labelled with the real names.
- One idea per diagram: a flow, what holds what, a before and after, or a small table of cases.
- Say so when values in a diagram or an example are made up.

## Between steps

Wait after every step.

- "next" or "n": the next step.
- A question: answer it within the same limit, restate in a line or two where the current step stands, then offer "next".
- The user is lost: do not repeat the step. Explain it again through a tangible everyday analogy, map each part of the analogy to the real name, restate the current step in those terms, and keep the analogy in the later steps.
- A request for a deep dive: give it, the limit does not apply, then return to the course.
- Last step: say that it is the last, and name in one line what was left out that is worth a deep dive.
