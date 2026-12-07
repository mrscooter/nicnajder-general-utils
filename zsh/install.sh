#!/usr/bin/env bash
# Symlink the shared oh-my-zsh aliases from this checkout; see --help.
set -euo pipefail

SRC=$(cd "$(dirname "$0")" && pwd -P)
# oh-my-zsh does not export ZSH_CUSTOM, so it is usually unset here: ask an interactive zsh, which
# has read .zshrc. The last line only, in case .zshrc prints something.
custom_dir() {
    local d=
    if [[ -n ${ZSH_CUSTOM:-} ]]; then echo "$ZSH_CUSTOM"; return; fi
    if command -v zsh >/dev/null; then
        d=$(zsh -ic 'print -r -- $ZSH_CUSTOM' 2>/dev/null </dev/null | tail -n 1) || true
    fi
    echo "${d:-$HOME/.oh-my-zsh/custom}"
}
CUSTOM=$(custom_dir)
usage() {
    cat <<EOF
Usage: $0 [--check]

Symlink the shared oh-my-zsh aliases from this checkout:
  $CUSTOM/aliases-shared.zsh   link to zsh/aliases-shared.zsh
This machine's own aliases stay in $CUSTOM/aliases.zsh, untracked. oh-my-zsh
sources it after the shared file, so a local alias wins on a clash. Links whose target was deleted
or renamed in the repo are removed. Idempotent: re-run after a git pull that adds files.
Needs oh-my-zsh installed. The custom folder is ZSH_CUSTOM if set, else what an interactive zsh
reports, else ~/.oh-my-zsh/custom.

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
if [[ ! -d $CUSTOM ]]; then
    # A run of every component (./install.sh without names) skips machines without oh-my-zsh.
    if [[ -n ${INSTALL_OPTIONAL:-} ]]; then echo "  skipped: $CUSTOM missing, oh-my-zsh not installed"; exit 0; fi
    problem "$CUSTOM: missing, install oh-my-zsh first"
    finish
fi
outside "$CUSTOM"

for f in "$SRC"/*.zsh; do link "$f" "$CUSTOM/$(basename "$f")"; done
prune "$CUSTOM"

finish
