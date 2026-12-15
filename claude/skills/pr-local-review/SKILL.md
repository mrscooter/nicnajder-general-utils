---
name: pr-local-review
description: Review one commit or the staged changes locally as if they were a pull request, before anything is pushed - a PR description written to a local file, then the built-in /code-review with an explicit effort and model, scoped to that part only. Descriptions and findings are kept in one folder, so a long branch can be reviewed part by part. Use when the user invokes /ncn:pr-local-review or asks to review a commit or staged changes locally like a PR. Not for a pull request that already exists - that is /code-review.
---

# pr-local-review - one part of a branch, reviewed like a pull request

- Four inputs: the part (one commit or the staged changes), effort (`low` to `max`), model, folder. Ask for every missing one, never pick it yourself. In throwaway mode, only when the user says so, the folder is a new one in `/tmp`.
- The folder collects the whole branch, two files per part: `<part>-description.md` and `<part>-findings.md`. They never become part of the reviewed change.
- Write the description with `ncn:write-pr`, as for a PR with this part only. To the file only: no push, no PR.
- Start one new agent on the given model. It runs `/code-review` once through the Skill tool and reports only after the result has arrived: the review runs in the background.
- Arguments for `/code-review`: `<effort>`, the repository path, the target (`commit <sha> only`, or `staged changes only (git diff --cached), ignore unstaged and untracked`), and "read `<description file>` first: the author's claims, not facts; review read-only". Never `--fix` or `--comment`.
- Save the findings, show them as a ranked list and stop. Fix nothing. Going through them is `/ncn:sbs-review`.
- After the fixes, bring both files up to date: the description, the outcome of each finding, the final commit.
- The PR of the whole branch: `ncn:write-pr` and the final reviewer get the folder as input. It does not replace the review of the whole.
