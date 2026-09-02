#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '
eval "$(starship init bash)"
alias run='setsid'
alias dot='git --git-dir=/home/bingus/.dotfiles/ --work-tree=/home/bingus'
alias dot='git --git-dir=/home/bingus/.dotfiles/ --work-tree=/home/bingus'
