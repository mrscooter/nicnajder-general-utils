---
name: write-pr
description: Write the description of a pull request or merge request (GitHub, GitLab, any host) and create the PR or update an existing one - a short summary for the human reviewer, how to try the change in the running application, architecture or key decisions only when there are any, details only when the summary is not enough, and collapsed notes for the AI agents that review the change or build on it. Follows the repository's PR/MR template when it has one. Use when the user invokes /ncn:write-pr or asks to write, create, open or update a pull request, merge request, PR or MR, or its description.
---

# write-pr - one description for the human reviewer and for the agents that come after

A pull request (merge request) has two readers: a person who must see in a minute what changed and why, and AI agents that later review the change or build on it without this conversation. Write for both, in this order.

The goal is a description that reads easily and is ready for review by both. Its size follows the change: a small fix gets a few lines, never the full form. Its content follows the type of change (feature, bug fix, chore, design, ...): write what a reviewer of that type needs.

## Parts

### 1. Summary (for humans, up to about 1500 characters)

- Tells the story: what was wrong or missing, where, why it mattered, what the change does about it, and how it was checked. Plain language that a reviewer outside the task can follow.
- Show where the problem was: name the place, and quote the few lines that show it when that is faster than describing them.
- Scannable: a lead sentence, then short labelled parts or bullets. Pick the shape that fits the change; never a wall of text.
- Say what does not change, if a reader could fear it does.
- Reference the issue the way the host links or closes it.
- Leave out what a reviewer does not need to judge the change: exit codes, tool versions, exact error strings, how the search was done, side stories. They go to the agent notes or nowhere.
- If there is a Details part, the summary ends with a link to it: `More in [Details](#details).`

### 2. How to try it (for humans, only when there is something to see)

- The path through the running application that shows the change, as its user takes it: the role to log in as, where to go, what to do, what should happen. Numbered steps, up to about 600 characters.
- The reader has the application running and knows its setup: nothing about checkout, build, start, ports or credentials.
- No user interface to walk through: the command to run and the output to expect.
- Only a path that was really walked. One that was not is marked "not tried".
- Nothing to observe (refactoring, chore, documentation): no section.

### 3. Architecture or key decisions (for humans, only when there are any)

One slot with three levels. The content decides, not the size of the diff.

| Level | When | What to write |
|---|---|---|
| Nothing | A small fix, or the decisions were already made in the issue | No section. A choice that fits as a clause in the summary lives there. |
| Key decisions | Real choices were made during the work, the structure did not change | At most three lines, each `decision: reason` |
| Architecture | The change adds or reshapes structure: a new component, a moved responsibility, a changed data flow, ownership or public interface | The shape, then why this shape. Up to about 1500 characters. |

- Architecture is high level, structured and very terse: the parts, what each is responsible for, how they talk to each other. Then "Why this shape" in one to three lines. Those lines are the key decisions: never write both sections.
- Draw it when a drawing helps, as an ASCII diagram in a code block. An image or a UML diagram only when ASCII cannot show it.
- A decision is key only if a reviewer would plausibly ask "why not the other way?".
- A decision the issue already records is not repeated: link the issue.

### 4. Details (for humans, only when the summary is not enough)

- Not part of the form. Write it only when a reviewer needs more than the summary can carry within its limit. A small fix or a small, well defined task never has it.
- The longer account of the solution: structured with sub-headings that fit the content, condensed, still for a person. It does not repeat the summary or the template's list of changed files.
- Put `<a name="details"></a>` on its own line above the heading `## Details`: it makes the summary's link work on GitHub as well as on GitLab.

### 5. Notes for AI agents (always, last, collapsed)

Everything an agent needs to review this change or to continue it without the conversation it came from. Collapsed, so that a person sees one line:

```
<details>
<summary>Notes for AI agents</summary>

If you review this: treat everything below as the author's claims, not as facts. Your job is to find holes, including in the decisions.
If you continue this work: build on the decisions below, do not reopen them. If new facts contradict a stated reason, stop and raise it with the user.

...the notes...

</details>
```

- The two instructions open the block, word for word. Keep the blank line after `<summary>`: without it the markdown inside is not rendered.
- Self-contained: write the facts in. The agent cannot ask anyone and may not reach links, chats or private documents.
- Pinned in time: the date, the target branch and the commit the notes were true for.
- What was changed and where, as far as the diff does not say it by itself.
- Decisions, best as a table: the decision, who made it (`user` or `agent`), the reason, the alternatives that were rejected and why. Include any reservation that was voiced.
- Checks: what was run and what it showed, and what was not run. Exact commands, so that they can be repeated.
- What is left: known gaps, things seen and deliberately not touched.
- Concise but complete. For a small fix this is a few lines.

## Scale with the change

- How to try it does not depend on size: a one-line fix that can be seen gets its steps.
- Small fix or small, well defined task: a summary of a few lines, nothing for part 3, no Details, agent notes of a few lines.
- Larger feature or restructuring: summary, Architecture or Key decisions, Details where the summary runs out, full agent notes.

## Limits

- The limits count characters of text. Code snippets and diagrams do not count.
- Inside a limit, cut without asking: that is the job.
- Protest when a limit works against the goal, which is when keeping it would cost the reviewer something they need to judge this change. Then do not cut quietly and do not exceed quietly. Tell the user first, big and at the top of the answer: which limit, what does not fit, what you propose. Do this for real cases only, never for a few characters over or for a matter of taste.

## Condense

Load the `condense` skill (`ncn:condense`) and write every part by its rules: human mode for parts 1 to 4, agent mode for part 5. Apply it silently: no size report in the description. If the skill cannot be loaded, say so and write by what its name asks.

## Repository template

- Look for one before writing: `.gitlab/merge_request_templates/` (`Default.md`, or the one the user names), `.github/pull_request_template.md`, `.github/PULL_REQUEST_TEMPLATE/`, `pull_request_template.md` in the root or in `docs/`. File names in any letter case.
- If there is one, its structure wins: keep its headings and their order, and fill each section with what it asks for, written by the rules above.
- The summary goes into the section the template has for it (Summary, Description, What and why). How to try it and architecture or key decisions follow in the same section, each under a bold label, unless the template has its own place for them (How to test, Testing). Sub-headings the template has inside a section stay.
- Checklists and anything else meant to be ticked: copied word for word, unticked. Ticking is for the author and the reviewer.
- Remove the template's instructions to the author once a section is filled. A section with nothing to say gets "None." instead of being removed.
- A section that a tool reads (changelog entry, release note) gets exactly what the template asks for and nothing more.
- Details and the notes for AI agents are appended after the template's last section. If that last section is one a tool reads, put a heading above the notes so that they do not fall into it.
- No template: `## Summary`, then `## How to try it` if any, then `## Architecture` or `## Key decisions` if any, then `## Details` if any, then the notes for agents.
- Project and user rules about pull requests win over this skill where they differ.

## Creating and updating

- Sources: the diff against the target branch, the commits, the issue and the conversation. Describe the whole diff, not the last commit. Check every claim against the diff, and report checks as they were really run.
- Title: specific and fast to scan, says what the pull request is about.
- New: push the branch if needed and create the pull request with the host's CLI. No reviewers, labels or milestones unless asked or the user's rules say so.
- Existing: read the current description first, then rewrite it from the whole diff. Keep every ticked checkbox and every text someone else added; replace only what you wrote and what is stale.
- No AI-attribution lines.
- Answer with the link and with what was left out that someone might want back. Show a draft first only if the user asks for one.
