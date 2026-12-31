[[ $- != *i* ]] && return
PS1="[\u@\h \W]\$ "

export PATH=$HOME/.local/bin:$PATH

alias rns="dbus-run-session niri --session"

alias ls="eza --color always --icons always --time-style long-iso --git --modified"
alias lt="ls --tree"
alias ll="ls -aal --group-directories-first"
alias poweroff="loginctl poweroff"
alias reboot="loginctl reboot"
alias reload="source ~/.bashrc"

eval "$(zoxide init --cmd cd bash)"
eval "$(oh-my-posh init bash --config ~/.config/oh-my-posh/ys.omp.json)"
