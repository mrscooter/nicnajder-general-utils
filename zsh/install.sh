#!/usr/bin/env bash
# Symlink the shared oh-my-zsh aliases from this checkout; see --help.
set -euo pipefail

SRC=$(cd "$(dirname "$0")" && pwd -P)
# Not exported by oh-my-zsh, so usually unset here; honored when it is.
CUSTOM=${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}
usage() {
    cat <<EOF
Usage: $0 [--check]

Symlink the shared oh-my-zsh aliases from this checkout:
  $CUSTOM/aliases-shared.zsh   link to zsh/aliases-shared.zsh
This machine's own aliases stay in $CUSTOM/aliases.zsh, untracked. oh-my-zsh
sources it after the shared file, so a local alias wins on a clash. Links whose target was deleted
or renamed in the repo are removed. Idempotent: re-run after a git pull that adds files.
Needs oh-my-zsh installed; set ZSH_CUSTOM when it uses another custom folder.

Options:
  --check     report what differs from the repo, change nothing
  -h, --help  show this help

Anything in the way of a link is moved to backups/<date>_<time>/ in this checkout, never
overwritten. Exit status: 0 all done or all in place, 1 something failed or differs, 2 bad
arguments.
EOF
}
# shellcheck source=../lib/link.sh
source "$SRC/../lib/link.sh" "$@"

# Creating the custom folder without oh-my-zsh would make its installer refuse to run.
[[ -d $CUSTOM ]] || { problem "$CUSTOM: missing, install oh-my-zsh first"; finish; }
outside "$CUSTOM"

for f in "$SRC"/*.zsh; do link "$f" "$CUSTOM/$(basename "$f")"; done
prune "$CUSTOM"

finish
