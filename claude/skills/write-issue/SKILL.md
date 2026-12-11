---
name: write-issue
description: Write and file an issue (GitLab, GitHub, any tracker) in three parts - a short story-telling summary for humans, readable specifics, and self-contained notes for the coding agent that will implement it, so decisions already made are not argued again. Use when the user invokes /ncn:write-issue or asks to write, create or file an issue or ticket for a task, bug or design, especially one that was just discussed.
---

# write-issue - one issue for the human reader and for the agent that implements it

An issue has two readers: a person who must understand in a minute what and why, and a coding agent that later has to do the work without this conversation. Write for both, in this order.

## An issue is an assignment

The reader must be able to start working from it: state what is broken or what is to be done, never "let's discuss". An open question is stated plainly as an open question, and resolving it is part of the assignment.

## Two modes

- With proposed solution: the analysis is done, only implementation and testing remain. The issue carries the solution.
- Without proposed solution: only the problem is identified or described. The issue carries the problem and what is known so far, and no fix, design or plan.

The user names the mode; otherwise take the best guess from the conversation. Say in the reply which mode was used.

## Structure

### 1. Summary (for humans, up to about 1500 characters)

- Tells the story: what is wrong or missing today, what should exist afterwards, and why it matters. Top-level language, no file paths or tag numbers unless the story needs one.
- Structured and scannable when the content has structure: a lead sentence, then short bullets or two or three short labelled parts. A plain paragraph only when it really reads better. Never a wall of text.
- Say what does not change, if a reader could fear it does.

### 2. Specifics (for humans, as long as the task needs)

- The outline of what is asked: behaviour, the parts involved, and with proposed solution the target shape. Sub-headings, short bullets, a layout sketch or a table where they help.
- For a bug, always: how to reproduce it, at a high level. If no reproduction is known, give the best idea that might lead to one and mark it as unverified.
- Key decisions, each with its one-line reason.
- Out of scope.
- Acceptance criteria ("Done when") if they are clear and can be expressed. For work judged by eye or by review (design, front-end polish, exploration) say how it will be judged instead, or leave the section out. Do not invent criteria.
- Readable by a person: not every small technical detail belongs here.

### 3. Notes for the coding agent

Everything needed to do the task without the conversation it came from. Concise, but complete.

- Self-contained: write the facts into the issue. The agent cannot ask anyone and may not reach links, chats or private documents.
- Pinned in time: state the date and the commit or branch the facts were true for. File and line references rot.
- Where things stand: the files and components involved and what each does today.
- Decisions with the alternatives that were rejected and why, best as a table. This is what stops the next session from reopening them. Include any reservation that was voiced.
- Facts the implementation needs that are not obvious from the code.
- How to work in the repo: rule files to read first, the commands that verify the result, and with proposed solution a sensible order of steps.

## Scale with the task

- Small bug: summary of two or three lines, specifics as a few bullets (how to reproduce, expected, actual), agent notes with where it is and how to verify. No empty sections for the sake of the form.
- Larger design or restructuring: the full structure above.

## Filing

- Sources: the conversation and the code. Verify claims against the code before writing them down; ask the user only for what cannot be found.
- Where: the tracker and project the user's rules name; if none, ask.
- Use this structure, not the repository's issue template, unless the user asks for the template.
- Title: specific, names the component and the change.
- No labels, assignees or milestones unless asked. Follow the user's writing rules (plain ASCII, no attribution lines).
- File it with the tracker's CLI and answer with the link. Show a draft first only if the user asks for one.
