# Ničnajder General Utils

A personal, long-term collection of dev configs, snippets and small tools, shared across machines. Strictly hands-on tech, no theory write-ups. You are welcome to use it on your own machine.

An installer symlinks the configs from this checkout into place, so editing a file in the repo (or a `git pull`) changes it on the machine right away. Machine-specific settings live in untracked local files that the shared configs pull in, so local tweaks never dirty the repo.

## What's inside

| directory | what | how you get it |
|---|---|---|
| [`claude/`](claude/) | Claude Code: global rules (`~/.claude/CLAUDE.md`), a two-line status line, key bindings, and the `ncn` plugin with skills (`/ncn:task-journal`, ...) | `./install.sh claude` |
| [`terminal/`](terminal/) | Ghostty + Zellij configs and keybindings, 9 matched color themes, the `term-theme` switcher, a vertical-tabs Zellij layout | `./install.sh terminal` |
| [`zsh/`](zsh/) | oh-my-zsh aliases for every machine (`gitlogoneline`, `gnpb`, `alias-ls`, `ncngu-pull`, ...); each machine keeps its own in an untracked `aliases.zsh` | `./install.sh zsh` |
| [`ai-trash-space/`](ai-trash-space/) | `~/workdir/ai-trash-space`, a directory for one-shot AI conversations with its own `AGENTS.md` and `CLAUDE.md`; `ai-trash-cd` goes there | `./install.sh ai-trash-space` |
| [`mytools.md`](mytools.md) | short list of rarely used tools that are easy to forget; `mytools` prints it, `mytools-edit` edits it | with `./install.sh zsh` |
| `lib/link.sh` | helpers shared by the component installers | - |

## Quick start

Requirements:

- bash, git
- `claude` component: the [Claude Code](https://claude.com/claude-code) CLI (`claude`) and `jq`
- `terminal` component: Ghostty >= 1.2, Zellij >= 0.45, `~/.local/bin` on `PATH`
- `zsh` component: zsh with [oh-my-zsh](https://ohmyz.sh), the install finds its custom folder (`$ZSH_CUSTOM`) by asking zsh, and a plain `./install.sh` skips the component when oh-my-zsh is missing; `micro` for the `*-edit` and `alias-add*` aliases

```bash
git clone https://github.com/mrscooter/nicnajder-general-utils.git ~/Tools/nicnajder-general-utils
cd ~/Tools/nicnajder-general-utils
./install.sh --check      # dry run: lists what would change, changes nothing
./install.sh              # install everything
./install.sh terminal     # ...or only some components
```

Read this before installing:

- **The Claude rules are opinionated.** `~/.claude/CLAUDE.md` will load [`claude/GLOBAL-GENERAL-CLAUDE.md`](claude/GLOBAL-GENERAL-CLAUDE.md): the repo owner's rules for Claude (answer style, what it may do in git without asking, no attribution in commits, code style). Read it first. To use your own rules, fork the repo and edit that file.
- **Only want the Claude skills?** `./claude/install.sh --plugin-only` sets up the `ncn` plugin and nothing else: your `~/.claude/CLAUDE.md`, `settings.json` and key bindings stay as they are, see [below](#install-only-the-claude-skills).
- **Existing configs get replaced, never deleted.** Anything in the way of a link (your `~/.claude/CLAUDE.md`, Ghostty or Zellij config, ...) is moved to `backups/<date>_<time>/` in the checkout. `~/.claude/CLAUDE.md` is only replaced after a warning where you type `YES`.
- **One exception: misspelled trash space directories are deleted, without a backup.** The `ai-trash-space` component removes `claude_trash_space`, `AiTrashSpace` and every other spelling of them from `~/workdir`, see [below](#the-ai-trash-space). `./install.sh --check` lists them first.
- **Keep the checkout where it is.** Almost everything installed is a symlink into it. If you move it, re-run `./install.sh` from the new place.

## How-to

### Check what is installed

```bash
./install.sh --check
```

Prints `ok` per component, or every difference from the repo; exits 1 if anything differs. The `ncn` plugin runs the same check at every Claude Code session start and warns you when something is off.

### Install only the Claude skills

```bash
./claude/install.sh --check --plugin-only    # dry run
./claude/install.sh --plugin-only
```

Sets up the `ncn` plugin (the skills and the session-start check) and leaves the rest of `~/.claude` alone: no rules, no status line, no key bindings. The session-start check then looks at the plugin only, for as long as nothing in `~/.claude` links into the checkout. To get the rest later, run `./install.sh claude`.

### Update

```bash
git pull
./install.sh      # only needed when the pull added, removed or renamed files, or changed ai-trash-space/
```

Edits to existing files are live right away, the links already point at them (the `ai-trash-space` rules are copies and need the re-run). A re-run also removes links to files that were deleted or renamed in the repo.

### Add Claude rules for one machine only

`~/.claude/LOCAL-CLAUDE.md` is a plain untracked file, created by the installer and never touched again. Its rules are loaded after the general ones and win where they differ:

```bash
echo '- This machine has no GPU: never suggest CUDA builds.' >> ~/.claude/LOCAL-CLAUDE.md
```

### Change the shared Claude rules

Edit `claude/GLOBAL-GENERAL-CLAUDE.md` in the checkout and commit. It applies from the next Claude Code session; other machines get it with `git pull`.

### Use the Claude skills

Type the command in Claude Code, optionally followed by the task, e.g. `/ncn:task-journal migrate billing to the v2 API`. Claude also uses a skill on its own when your request matches its description.

| command | use it for |
|---|---|
| `/ncn:task-journal` | long, multi-session tasks (bug hunts, migrations, audits): keeps a journal on disk (brief, findings, status, progress log) that survives context compaction and new sessions |
| `/ncn:3approaches` | one matter-of-taste decision in a GUI app (design, layout, copy, motion, a flow) as N variants you switch between live in the running app; after you pick, the rest is removed without a trace. Any stack; several decisions can be live side by side, each with its own switcher. Has a handoff mode: an unattended agent builds all variants and writes a manifest, a later session finalizes |
| `/ncn:sbs-review` | going through code-review findings one at a time (accept / reject / defer / won't fix), then implementing what was agreed; pairs with `/code-review` |
| `/ncn:sbs-howto` | being walked through a how-to one step per message, Claude waits for you in between |
| `/ncn:sbs-course` | learning any topic (a general concept from any field, an architecture, a piece of code) as a short course of small messages: big picture first, one layer deeper each step, with diagrams, worked examples and condensed code; gives a basic understanding, deep dives on request |
| `/ncn:sbs-resolve` | a long answer or discussion with many points to resolve, walked one message at a time: the course of action first, then each point, then the closer; Claude moves on only after you settle the current point and changes nothing before you say so |
| `/ncn:write-issue` | writing and filing an issue in three parts: a short summary and readable specifics for people, and self-contained notes (state, decisions, rejected alternatives, how to verify) for the coding agent that will implement it |
| `/ncn:write-pr` | writing a pull request (merge request) description and creating or updating the PR: a short summary for the reviewer, the path through the running application that shows the change, architecture or key decisions only when there are any, details only when the summary is not enough, and collapsed notes for the AI agents that review the change or build on it; follows the repository's PR/MR template |
| `/ncn:review-local-change` | reviewing a change locally like a pull request: the staged changes, one commit, a range of commits or the full branch; writes a description of the change to a local file, then runs `/code-review` on exactly that change, with the effort and model you name; description, findings and resolution stay in one folder per branch or task, for later reviews and the final PR to reuse |
| `/ncn:condense` | making a text shorter for its reader, in two modes: for a human (same understanding from a lighter, better ordered text; exotic detail may go) or for an AI agent (every operative fact stays, everything else goes); a text that is already dense is left alone |
| `/ncn:nitrancina` | Claude speaks nitránčina, the Slovak dialect of Nitra |

The `sbs-` skills work step by step: one message at a time, waiting for you in between. Type `/ncn:sbs` to list them.

Skills load from the checkout: edits to `claude/skills/*/SKILL.md` apply at the next session start or after `/reload-plugins`.

### Switch the terminal theme

```bash
term-theme                # list themes, * marks the active one
term-theme next           # next theme in the same group (light or dark)
term-theme venetian       # pick one by name; "dark" is short for gold-dim
zellij -l vtabs           # Zellij with the tab list in a left sidebar
```

Ghostty and Zellij switch together, live. The choice is per machine and stays out of the repo. Theme list, editing the configs and adding a theme: [`terminal/README.md`](terminal/README.md).

### Add aliases

```bash
alias-add          # this machine only: $ZSH_CUSTOM/aliases.zsh, untracked
alias-add-shared   # every machine: zsh/aliases-shared.zsh in the checkout, commit it
alias-ls           # print both files
```

New aliases apply in new shells, or after `omz reload`. oh-my-zsh sources the shared file first, so a local alias with the same name wins.

### Install without prompts (containers, scripts)

```bash
./install.sh --yes claude
```

Answers `YES` to every confirmation. What gets replaced still goes to `backups/`.

### Undo: uninstall and restore backups

```bash
cd ~/Tools/nicnajder-general-utils
claude plugin uninstall ncn@nicnajder-general-utils
claude plugin marketplace remove nicnajder-general-utils
# Remove every link that points into this checkout.
find ~/.claude ~/.config/ghostty ~/.config/zellij ~/.local/bin "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}" -maxdepth 2 -type l -lname "$(pwd -P)/*" -delete
ls backups/                                          # one directory per install run that moved something
cp -a --remove-destination backups/<date>_<time>/. ~/
```

The oldest backup directory holds what was there before the first install. Keep `--remove-destination`: with a link still in place, plain `cp -a` writes through it into the repo file. The installer also set `statusLine` in `~/.claude/settings.json` without backing up the old value: remove it or set your own back. The untracked local files (`~/.claude/LOCAL-CLAUDE.md`, `~/.config/ghostty/local.ghostty`, `~/.config/zellij/themes/active.kdl`) and `~/workdir/ai-trash-space` stay until you delete them.

### Add a new component

Snippets that are only sourced or copied by hand just need a directory per tool (`python/`, ...) and a line under [What's inside](#whats-inside). For something to install, add `<name>/install.sh` (executable) built on `lib/link.sh`:

```bash
#!/usr/bin/env bash
# Symlink the foo config from this checkout; see --help.
set -euo pipefail

SRC=$(cd "$(dirname "$0")" && pwd -P)
usage() { echo "Usage: $0 [--check] [--yes]"; }
# shellcheck source=../lib/link.sh
source "$SRC/../lib/link.sh" "$@"

outside "$HOME/.config/foo"                          # refuse to install through a link into the checkout
link "$SRC/foo.conf" "$HOME/.config/foo/foo.conf"    # anything in the way goes to backups/
prune "$HOME/.config/foo"                            # drop links to files deleted from the repo
finish
```

Then add `<name>` to `ALL` and to the help text in the top-level `install.sh`. `--check`, `--yes`, backups and the exit status come from `lib/link.sh`, whose header documents the helpers. Lint with `shellcheck` (`.shellcheckrc` makes it follow the `source` into `lib/link.sh`).

## Reference

### What `./install.sh claude` sets up

| on the machine | what it is |
|---|---|
| `~/.claude/CLAUDE.md` | link to `claude/TOP-LEVEL-CLAUDE.md`, which imports the two files below; local rules win |
| `~/.claude/GLOBAL-GENERAL-CLAUDE.md` | link to `claude/GLOBAL-GENERAL-CLAUDE.md`, the rules for every machine |
| `~/.claude/LOCAL-CLAUDE.md` | this machine's own rules: a plain file, created if missing, never touched after |
| `~/.claude/statusline-command.sh` | link to `claude/statusline-command.sh` |
| `statusLine` in `~/.claude/settings.json` | set to run the script above; no other key is touched |
| `~/.claude/keybindings.json` | link to `claude/keybindings.json`: only the bindings added on top of Claude Code's built-in defaults |
| plugin `ncn@nicnajder-general-utils` | `claude/` itself, loaded in place from the checkout: the skills and the session-start check |

- `TOP-LEVEL-CLAUDE.md` is not named `CLAUDE.md` so that Claude doesn't load it as project instructions while working on this repo.
- The plugin is listed in `.claude-plugin/marketplace.json` at the repo root, defined in `claude/.claude-plugin/plugin.json`; its session-start check is `claude/hooks/check-install.sh`.
- `~/.claude/skills` must be a real directory or absent: the installer removes links in it that point into this checkout (skills come from the plugin), and a `~/.claude/skills` that is itself a link is removed (if it points to `claude/skills`) or moved to the backups.
- `keybindings.json` is shared whole: Claude Code has no per-machine layer for it, so a binding for one machine only has no place yet.
- The rest of `settings.json` stays per machine; `claude plugin` adds its own two entries for the plugin.
- `./claude/install.sh --plugin-only` sets up the last row of the table only.

### The status line

Line 1: account, model, context use, effort, 5-hour and 7-day usage limits with reset times. Line 2: directory, git branch, lines added/removed. The icons need a [Nerd Font](https://www.nerdfonts.com/). For the usage limits it reads your Claude Code login token (`CLAUDE_CODE_OAUTH_TOKEN`, the macOS keychain, `~/.claude/.credentials.json` or `secret-tool`) and queries `api.anthropic.com/api/oauth/usage`, cached for 60 s in `/tmp/claude/`.

### Terminal

What gets linked where, the theme list and how the per-machine theme works: [`terminal/README.md`](terminal/README.md).

### The AI trash space

`./install.sh ai-trash-space` creates `~/workdir/ai-trash-space` (and `~/workdir` if missing), a directory for short one-shot AI conversations and tryouts.

| in `~/workdir/ai-trash-space` | what it is |
|---|---|
| `AGENTS.md` | copy of `ai-trash-space/TRASH-SPACE-AGENTS.md`, the rules for conversations there |
| `CLAUDE.md` | `@AGENTS.md`, so Claude Code reads the same rules |

- The directory and both files are real, not links: Claude Code does not load an import that resolves outside the project until it is approved. To change the rules, edit the file in the checkout and re-run the installer; a copy edited in place is moved to the backups and replaced.
- The same directory under another name in `~/workdir` is deleted with everything in it, without a backup: `claude` or `ai` + `trash` + `space` in any letter case, with `-`, `_` or nothing in between, except `ai-trash-space` itself.
- Everything else in `~/workdir/ai-trash-space` is left alone.
