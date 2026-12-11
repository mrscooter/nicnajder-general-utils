---
name: mini-course
description: Teach any topic as a short course of small messages - one step per message, big picture first, one layer deeper each step, waiting for the user in between. Aims at a basic working understanding, not full technical depth. Use when the user invokes /ncn:mini-course.
---

# mini-course - a topic in small steps, big picture first

Any question can be the topic: a general concept from any field, or something specific in the material at hand (code, config, documents). Its answer has layers, from a high-level description down to specifics. The course walks them top down.

The goal is a basic understanding of the topic: which parts exist, what each one is or does, and how they work together. Not full depth. 

## Before step 1

- Find where the topic lives:
  - In material at hand (code, config, docs): read it and teach only what you found there.
  - In general knowledge: teach from knowledge.
  - Both (a general concept and how this code base uses it): the concept first, then the material.
- Level: start from what the question shows the user already knows. Ask one question before step 1 only if the course depends on it and it cannot be told.
- Plan all steps; don't show the plan.
  - Step 1: the whole thing in one picture - what it is and what it is for. No internals.
  - Each later step: one new concept, one layer deeper, built on the steps before.
  - Last step: the parts working together, on the case that made the user ask if there is one, otherwise on one example from start to end.
- Check the details of a step right before sending it, in the material if the topic lives there. If the plan changes, change M.

## One step per message

**Step N of M: <title>**

- Text, plus diagrams, worked examples and condensed citations of the material where they help. As many as the step needs, placed where they fit: before the text, after it or between its paragraphs.
- The text is 1000 to 1500 characters, never more. Diagrams, code snippets, examples and citations do not count.

The text:
- Says the one concept of this step, what each diagram, example or citation shows, and how the step connects to earlier steps ("the table from step 3").
- Plain words, short paragraphs. A term is introduced once and then kept.
- Ends with the consequence the next step builds on, if there is one.

Leave out edge cases, special variants, error handling, concurrency, performance, history and alternatives, unless one of them is the concept of the step.

## Worked examples

- The smallest case that shows the concept, with concrete values: the numbers of one trade, a short complete code sample for a language feature.
- Where possible carry one example through the course and extend it each step.

## Citations

For a topic that lives in material at hand.

- Cite the real code or text, condensed to the lines that carry the concept.
- When explaining codebase, label condensed code `(condensed)`
- Keep the real names and the real order of statements. Drop logging, error paths, guards, casts and arguments that do not matter here. Never invent what you cite.
- A data structure: only the members that matter, each with what it stores.
- A comment on a line only where it carries the point or points to a later step.

## Diagrams

- Plain ASCII in a code block, labelled with the real terms.
- One idea per diagram: a flow, a timeline, what holds what, a before and after, or a small table of cases.

## Between steps

Wait after every step.

- "next" or "n": the next step.
- A question: answer it within the same limit, restate in a line or two where the current step stands, then offer "next".
