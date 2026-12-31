[[ $- != *i* ]] && return
PS1='[\u@\h \W]\$ '

export PATH=$HOME/.local/bin:$PATH

alias rns='dbus-run-session niri --session'

alias ls='ls --color=auto'
alias poweroff='loginctl poweroff'
alias reboot='loginctl reboot'

eval "$(oh-my-posh init bash --config ~/.config/oh-my-posh/ys.omp.json)"
