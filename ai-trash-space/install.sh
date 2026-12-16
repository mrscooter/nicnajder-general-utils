#!/usr/bin/env bash
# Set up ~/workdir/ai-trash-space, the directory for one-shot AI conversations; see --help.
set -euo pipefail

SRC=$(cd "$(dirname "$0")" && pwd -P)
usage() {
    cat <<EOF
Usage: $0 [--check]

Set up ~/workdir/ai-trash-space, a directory for short one-shot AI conversations and tryouts:
  AGENTS.md   copy of ai-trash-space/TRASH-SPACE-AGENTS.md, the rules for conversations there
  CLAUDE.md   imports AGENTS.md
The directory and both files are real, not links into this checkout: Claude Code does not load an
import that resolves outside the project until it is approved. ~/workdir is created if missing.
Idempotent: re-run after a git pull that changes the rules.

DELETES, without a backup, the same directory under any other spelling in ~/workdir:
claude_trash_space, claude-trash-space, claudeTrashSpace, ai_trash_space, AiTrashSpace, ...
--check lists them first.

Options:
  --check     report what differs from the repo, change nothing
  -h, --help  show this help

Anything else in the way (a link or file named ai-trash-space, a changed AGENTS.md or CLAUDE.md) is
moved to backups/<date>_<time>/ in this checkout, never overwritten. Exit status: 0 all done or all
in place, 1 something failed or differs, 2 bad arguments.
EOF
}
# shellcheck source=../lib/link.sh
source "$SRC/../lib/link.sh" "$@"

WORK=$HOME/workdir
SPACE=$WORK/ai-trash-space
outside "$WORK"

# remove_misnamed: delete the entries of ~/workdir that are the trash space under another spelling.
remove_misnamed() {
    local d name
    # Compares the names as listed: on a case-insensitive disk (macOS) a lookup of AI-Trash-Space
    # would find ai-trash-space.
    for d in "$WORK"/*; do
        name=$(basename "$d")
        [[ $name != ai-trash-space ]] || continue
        case $(printf %s "$name" | tr '[:upper:]' '[:lower:]' | tr -d '_-') in
            aitrashspace|claudetrashspace) ;;
            *) continue ;;
        esac
        if (( CHECK )); then problem "$d: wrong name for $SPACE, would be deleted"
        else rm -rf "$d"; changed "deleted $d (wrong name for $SPACE)"; fi
    done
}

# directory: make sure SPACE is a real directory.
directory() {
    [[ -d $SPACE && ! -L $SPACE ]] && return 0
    if (( CHECK )); then
        if [[ -e $SPACE || -L $SPACE ]]; then problem "$SPACE: not a real directory"
        else problem "$SPACE: missing"; fi
        return 0
    fi
    if [[ -e $SPACE || -L $SPACE ]]; then backup "$SPACE"; fi
    mkdir -p "$SPACE"
    changed "created $SPACE"
}

# put TEXT TO: make TO a regular file that holds TEXT.
put() {
    local text=$1 to=$2
    [[ -f $to && ! -L $to && $(cat "$to") == "$text" ]] && return 0
    if (( CHECK )); then
        if [[ -e $to || -L $to ]]; then problem "$to: differs from the repo"
        else problem "$to: missing"; fi
        return 0
    fi
    if [[ -e $to || -L $to ]]; then backup "$to"; fi
    printf '%s\n' "$text" > "$to"
    changed "wrote $to"
}

remove_misnamed
directory
put "$(cat "$SRC/TRASH-SPACE-AGENTS.md")" "$SPACE/AGENTS.md"
put "@AGENTS.md" "$SPACE/CLAUDE.md"

finish
