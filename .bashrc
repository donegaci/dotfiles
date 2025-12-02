# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# History settings
HISTSIZE=10000
HISTFILESIZE=20000
HISTCONTROL=ignoreboth:erasedups
shopt -s histappend

# Check window size after each command
shopt -s checkwinsize

# Better directory navigation
shopt -s autocd 2>/dev/null
shopt -s cdspell 2>/dev/null
shopt -s dirspell 2>/dev/null

# Enhanced globbing
shopt -s globstar 2>/dev/null
shopt -s nocaseglob 2>/dev/null

# Colors
export CLICOLOR=1
export LS_COLORS='di=34:ln=35:so=32:pi=33:ex=31:bd=34;46:cd=34;43:su=30;41:sg=30;46:tw=30;42:ow=30;43'

# Aliases
if ls --color=auto &>/dev/null; then
    alias ls='ls --color=auto'
else
    alias ls='ls -G'
fi
alias ll='ls -lah'
alias la='ls -A'
alias l='ls -CF'
alias grep='grep --color=auto'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# Git aliases
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline --graph --decorate'
alias gd='git diff'

# Load bash completion
if [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
elif [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
elif [ -f "$HOME/dotfiles/.bash-completion/bash_completion" ]; then
    . "$HOME/dotfiles/.bash-completion/bash_completion"
fi

# Enable programmable completion features
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

# Git prompt
if [ -f "$HOME/dotfiles/.bash-git-prompt/gitprompt.sh" ]; then
    GIT_PROMPT_ONLY_IN_REPO=1
    GIT_PROMPT_THEME=Default
    source "$HOME/dotfiles/.bash-git-prompt/gitprompt.sh"
else
    # Fallback prompt with basic git info
    parse_git_branch() {
        git branch 2>/dev/null | sed -e '/^[^*]/d' -e 's/* \(.*\)/(\1)/'
    }
    PS1='\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[33m\]$(parse_git_branch)\[\033[00m\]\$ '
fi

# Better tab completion
bind 'set show-all-if-ambiguous on'
bind 'set completion-ignore-case on'
bind 'set colored-stats on'
bind 'set visible-stats on'
bind 'set mark-symlinked-directories on'
bind 'set colored-completion-prefix on'
bind 'set menu-complete-display-prefix on'

# Arrow key completion (like zsh autosuggestions)
bind '"\e[A": history-search-backward'
bind '"\e[B": history-search-forward'

# CTRL+arrows for word navigation
bind '"\e[1;5C": forward-word'
bind '"\e[1;5D": backward-word'

# Better directory stack
alias dirs='dirs -v'
alias d='dirs -v | head -10'

# Quick directory navigation
pushd() {
    command pushd "$@" > /dev/null
}
popd() {
    command popd "$@" > /dev/null
}

# Colored man pages
export LESS_TERMCAP_mb=$'\e[1;32m'
export LESS_TERMCAP_md=$'\e[1;32m'
export LESS_TERMCAP_me=$'\e[0m'
export LESS_TERMCAP_se=$'\e[0m'
export LESS_TERMCAP_so=$'\e[01;33m'
export LESS_TERMCAP_ue=$'\e[0m'
export LESS_TERMCAP_us=$'\e[1;4;31m'

# Editor
export EDITOR=vim
export VISUAL=vim

# Path
export PATH="$HOME/bin:$HOME/.local/bin:$PATH"

HOST=""
if [ -e /etc/host_alias ]; then
 	HOST=$(head -n 1 /etc/host_alias)
else
      HOST=$(hostname)
fi

if [ -n "$SLURM_JOB_ID" ]; then
    PS1="[${debian_chroot:+($debian_chroot)}\u@$HOST:\w] $ "
else
    # colour the hostname red when outside a slurm job so user knows
    PS1="[${debian_chroot:+($debian_chroot)}\[\e[1;91;0m\]\u\[\e[1;91;3m\]@\[\e[1;91;3m\]$HOST\[\e[m\]:\w] $ "
fi
