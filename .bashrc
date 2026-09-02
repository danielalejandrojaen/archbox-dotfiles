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

# fzf
eval "$(fzf --bash)"
export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_DEFAULT_OPTS="--height 40% --layout=reverse --border --preview 'bat --color=always --style=numbers {}'"

# zoxide
eval "$(zoxide init bash)"

# aliases
alias ls='eza --icons=auto'
alias ll='eza -la --icons=auto'
alias cat='bat'
alias cd='z'

function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
	rm -f -- "$tmp"
}
export PATH="$HOME/.cargo/bin:$PATH"
