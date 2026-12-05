# Aliases for every machine, linked into $ZSH_CUSTOM by zsh/install.sh. This machine's own aliases go
# in $ZSH_CUSTOM/aliases.zsh: oh-my-zsh sources it after this file, so it wins on a clash.

# This checkout, found through the link oh-my-zsh sources this file by.
_ncngu=${${(%):-%x}:A:h:h}

alias gitlogoneline='git log --graph --oneline'
alias glol='gitlogoneline'
alias git-nopager-branch='git --no-pager branch'
alias gnpb='git-nopager-branch'

# Debian and Ubuntu ship bat as batcat.
if (( $+commands[batcat] && ! $+commands[bat] )); then alias bat='batcat'; fi

alias alias-ls='cat $ZSH_CUSTOM/aliases*.zsh(N)'
alias alias-add='micro $ZSH_CUSTOM/aliases.zsh'
alias alias-add-shared="micro ${(q)_ncngu}/zsh/aliases-shared.zsh"

alias ncngu-pull="git -C ${(q)_ncngu} pull"
alias ncngu-br="git -C ${(q)_ncngu} branch --show-current"

unset _ncngu
