#
# ~/.bashrc
#

[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'

# Modernized prompt with fixed (____> shape for user info, optimized for foot
PS1='\n\[\e[38;2;203;166;247m\]╭─\[\e[38;2;203;166;247m\]\[\e[48;2;203;166;247m\]\[\e[38;2;30;30;46m\]  \[\e[1;38;2;30;30;46m\]\u@\h \[\e[49m\]\[\e[38;2;203;166;247m\]\[\e[0m\] \[\e[38;2;137;180;250m\]\w \n\[\e[38;2;203;166;247m\]╰─\[\e[38;2;148;226;213m\]❯ \[\e[0m\]'
export PATH="$HOME/Applications:$PATH"
