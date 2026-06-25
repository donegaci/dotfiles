# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

# History
HISTCONTROL=ignoreboth
shopt -s histappend
HISTSIZE=1000
HISTFILESIZE=2000

# Check window size after each command
shopt -s checkwinsize

# OS-specific aliases
case "$(uname -s)" in
  Darwin)
    alias ls='ls -G'
    alias ll='ls -lG'
    ;;
  Linux)
    alias ls='ls --color=auto'
    alias ll='ls -l --color=auto'
    alias grep='grep --color=auto'
    ;;
esac

# Completion
if [[ -f /usr/share/bash-completion/bash_completion ]]; then
  . /usr/share/bash-completion/bash_completion
elif [[ -f /etc/bash_completion ]]; then
  . /etc/bash_completion
elif [[ -f /usr/local/etc/bash_completion ]]; then
  . /usr/local/etc/bash_completion
fi
