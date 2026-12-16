# Aliases for every machine, linked into $ZSH_CUSTOM by zsh/install.sh. This machine's own aliases go
# in $ZSH_CUSTOM/aliases.zsh: oh-my-zsh sources it after this file, so it wins on a clash.

# This checkout, found through the link oh-my-zsh sources this file by.
_ncngu=${${(%):-%x}:A:h:h}

alias gitlogoneline='git log --graph --oneline'
alias git-nopager-branch='git --no-pager branch'
alias gnpb='git-nopager-branch'

# Debian and Ubuntu ship bat as batcat.
if (( $+commands[batcat] && ! $+commands[bat] )); then alias bat='batcat'; fi

alias alias-ls='cat $ZSH_CUSTOM/aliases*.zsh'
alias alias-add='micro $ZSH_CUSTOM/aliases.zsh'
alias alias-add-shared="micro ${(q)_ncngu}/zsh/aliases-shared.zsh"

alias ncngu-pull="git -C ${(q)_ncngu} pull"
alias ncngu-br="git -C ${(q)_ncngu} branch --show-current"
alias ncngu-cd="cd ${(q)_ncngu}"

# Rarely used tools that are easy to forget.
alias mytools="cat ${(q)_ncngu}/mytools.md"
alias mytools-edit="micro ${(q)_ncngu}/mytools.md"

# Checked out under ~/Tools on every machine.
alias webdev-zsh='cd ~/Tools/WedDevDockerRun/FullStackWebDevDocker && ./zsh-into-docker-container.sh'
alias webdev-up='cd ~/Tools/WedDevDockerRun/FullStackWebDevDocker && ./up.sh'
alias gdd-zsh='cd ~/Tools/GeneralDevDockerRun/GeneralDevDocker && ./zsh-into-docker-container.sh'
alias gdd-up='cd ~/Tools/GeneralDevDockerRun/GeneralDevDocker && ./up.sh'
alias proton-drive='~/Tools/proton-drive'
alias agents-to-claude='echo "@AGENTS.md" > CLAUDE.md'

# Directory for short one-shot conversations/tryouts
alias ai-trash-cd='cd ~/workdir/ai-trash-space'

unset _ncngu
