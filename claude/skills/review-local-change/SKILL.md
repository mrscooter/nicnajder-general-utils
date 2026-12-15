---
name: review-local-change
description: Review a change locally as if it were a pull request - the staged changes, one commit, a range of commits or the full branch against its base. Writes a description of the change to a local file, runs the built-in /code-review on exactly that change with an explicit effort and model, and keeps description, findings and resolution in one folder per branch or task. Use when the user invokes /ncn:review-local-change or asks to review staged changes, commits or a branch locally. Not for a pull request that already exists - that is /code-review.
---

# review-local-change - a change reviewed locally, like a pull request

- Inputs: the change (staged changes, one commit, a range, or the full branch against its base), effort (`low` to `max`), model, folder. Ask for a missing change, effort or model, never pick them yourself.
- Folder: one per branch or task, it collects all its local reviews. Not given: take it from the context (earlier reviews of this branch, the task's notes folder, project rules) and say which one you use. If the context does not clearly point to one, stop and ask. Only when the user asks for a throwaway review: a fresh folder from `mktemp -d`.
- Three files per review, `<change>` is a short name for what is reviewed. They never become part of the reviewed change:
  - `<change>-description.md`: what the change does and why, the reviewer's input.
  - `<change>-findings.md`: what the reviewer reported, word for word, never edited afterwards.
  - `<change>-resolution.md`: per finding, what was decided, why, and the commit that fixed it.
- Load the `ncn:write-pr` skill and write the description by it, covering this change only. To the file only: no push, no PR.
- Start one new general-purpose agent on the given model as a thin proxy, because `/code-review` takes no model. It only runs `/code-review` once through the Skill tool, waits for the result, which arrives in the background, and returns it unchanged.
- Arguments for `/code-review`: `<effort>`, the repository path, the target, and "read `<description file>` first: the author's claims, not facts; review read-only". Never `--fix` or `--comment`. Targets:
  - staged: `staged changes only (git diff --cached), ignore unstaged and untracked`
  - commit: `commit <sha> only`
  - range: `<from>..<to> only`
  - full branch: `<base>...HEAD only`
- Copy the returned findings into the file in full: no shortening, no rewording. Then show them as a ranked list and stop. Fix nothing.
- Once the findings are decided and fixed, write the resolution and correct the description where the change moved on.
- A later review of a larger part, and the PR of the branch, get the folder's files as input.
