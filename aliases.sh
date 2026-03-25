#!/bin/bash
# Bash Productivity Kit — aliases and functions that save 30+ min/day
# Source this file: echo "source ~/bash-productivity-kit/aliases.sh" >> ~/.bashrc

# === Git shortcuts ===
alias gs='git status -sb'
alias gp='git push -u origin $(git branch --show-current)'
alias gl='git log --oneline --graph --decorate -20'
alias ga='git add -A && git status -sb'
alias gc='git commit -m'
alias gd='git diff --stat'
alias gb='git branch -a'

# === Navigation ===
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
mkcd() { mkdir -p "$1" && cd "$1"; }

# === Utilities ===
alias serve='python3 -m http.server 8000'
alias port='lsof -i -P -n | grep LISTEN | grep'
alias myip='curl -s ifconfig.me'
alias weather='curl -s wttr.in/?format=3'
alias dclean='docker system prune -af --volumes'

# === File operations ===
alias ll='ls -lah'
alias lt='ls -lahtr'  # Sort by time, newest last
alias lsize='du -sh * | sort -rh | head -20'

# === Search ===
alias f='find . -name'
alias h='history | grep'

# === JSON ===
alias jpp='python3 -m json.tool'  # Pretty-print JSON from stdin

# === Quick edits ===
alias bashrc='${EDITOR:-vim} ~/.bashrc && source ~/.bashrc'
alias hosts='sudo ${EDITOR:-vim} /etc/hosts'

# === Safety ===
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'

echo "✅ Bash Productivity Kit loaded. Type 'alias' to see all shortcuts."
