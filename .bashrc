export T3CODE_TELEMETRY_ENABLED=false
export DO_NOT_TRACK=1


# OPENSPEC:START
# OpenSpec shell completions configuration
if [ -d "/Users/luca/.local/share/bash-completion/completions" ]; then
  for f in "/Users/luca/.local/share/bash-completion/completions"/*; do
    [ -f "$f" ] && . "$f"
  done
fi
# OPENSPEC:END

#!/bin/bash

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# 加载个性化配置
if [ -f "$HOME/.bashrc.private" ]; then
  . "$HOME/.bashrc.private"
fi

# Homebrew 初始化
eval "$(/opt/homebrew/bin/brew shellenv)"

######################################################
# 环境变量
######################################################
export LC_ALL=en_US.UTF-8
export LANG=en_US.UTF-8

export EDITOR='vim'

export HISTSIZE=5000
export HISTFILESIZE=10000
export HISTTIMEFORMAT="%F %T "

export PATH=$PATH:$HOME/bin
# deno
export DENO_INSTALL="/Users/luca/.deno"
export PATH="$DENO_INSTALL/bin:$PATH"
# GoLand
export PATH="$PATH:/Applications/GoLand.app/Contents/MacOS"
# PHP
export PATH="$HOME/.composer/vendor/bin:$PATH" 
# asdf
export PATH="${ASDF_DATA_DIR:-$HOME/.asdf}/shims:$PATH"

export GOPROXY=https://goproxy.cn,direct
export GO111MODULE=on
#export GOSUMDB=off
export GOSUMDB=sum.golang.org
export GOPATH=$HOME/go
export PATH=$GOPATH/bin:$PATH

# krew
export PATH="${KREW_ROOT:-$HOME/.krew}/bin:$PATH"


######################################################
# shell 基础配置（如 set -o vi / set -o emacs）
######################################################
# shopt -s autocd
# shopt -s histappend
# bind '"\e[A": history-search-backward'
# bind '"\e[B": history-search-forward'


######################################################
# 开发环境管理器
######################################################
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion


######################################################
# 常用 alias、function
######################################################
alias cmd-help='tldr'
function cmd-cheat() {
	curl "cheat.sh/$1"
}
export -f cmd-cheat

# NAVIGATION
alias ..="cd .."
alias ...="cd ../.."
function mkcd() {
	mkdir -p "$1" && cd "$1"
}

# GIT 快捷命令
alias gs='git status -sb'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline --graph --decorate -20'
alias gd='git diff'

# SHORTCUT
alias reload="source ~/.bash_profile"
alias _="sudo"
alias hosts="sudo $EDITOR /etc/hosts"
alias l="ls -la"
alias ll="ls -lh"
alias path="echo -e ${PATH//:/\\n}"
alias ~="cd ~"
alias e?='echo $?'
# alias vi='nvim'
# alias vim="nvim"

alias v='fd --type f --hidden --exclude .git  | fzf-tmux -p --reverse | xargs nvim'

# Always enable colored `grep` output
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'

alias npm-list="npm list -g --depth=0"
alias npm-reg="npm config get registry"
alias npm-reg-def="npm config set registry https://registry.npmjs.org/"
alias npm-reg-tb="npm config set registry https://registry.npmmirror.com"

alias reactapp="npx create-react-app"

alias tscv="tsc --version"

alias tomcat-conf="cd /opt/homebrew/etc/tomcat"
alias tomcat-start="brew services start tomcat"
alias tomcat-stop="brew services stop tomcat"
alias tomcat-run="/opt/homebrew/opt/tomcat/bin/catalina run"
alias java-shell="jshell"

alias python="python3"
alias pip="pip3"
alias pipf="pip3 freeze > requirements.txt"

alias gs="git status"
alias gl="git log --oneline --decorate --color"
alias glh="git log --all --graph --decorate --oneline"
# https://stackoverflow.com/a/9074343
alias gl1="git log --graph --abbrev-commit --decorate --format=format:'%C(bold blue)%h%C(reset) - %C(bold green)(%ar)%C(reset) %C(white)%s%C(reset) %C(dim white)- %an%C(reset)%C(auto)%d%C(reset)' --all"
alias gl2="git log --graph --abbrev-commit --decorate --format=format:'%C(bold blue)%h%C(reset) - %C(bold cyan)%aD%C(reset) %C(bold green)(%ar)%C(reset)%C(auto)%d%C(reset)%n''          %C(white)%s%C(reset) %C(dim white)- %an%C(reset)'"
alias gst="git stash -u"
alias gust="git restore --staged ."
alias gb="git branch"
alias gc="git checkout"
alias gdiff="git diff"
alias grh="git reset --hard HEAD"
alias gaa='git add .'
alias gaaa='git add -A'
alias gi='git init'
alias gp='git pull'
alias gpsh='git push'
alias gss='git status -s'
alias gcn="git config user.name"
alias gce="git config user.email"

# 获取指定名称的WIFI密钥，例：getwifipwd "CDS"
alias getwifipwd="security find-generic-password -wa"
# 拷贝终端输出，例：getwifipwd "CDS" | pbcopy
alias copy="pbcopy"

# 获取局域网 IP 地址
alias internalip="ifconfig en0 | grep inet | awk '{ print $2 }'" 
alias inetip="internalip | grep -o 'inet [0-9\.]*'"

# 本地代理 VPN
alias vpn="export http_proxy=http://127.0.0.1:7897 https_proxy=http://127.0.0.1:7897 all_proxy=socks5://127.0.0.1:7897"
alias vpn-ls="curl -s ipinfo.io | jq -r '.region, .country' | sed -E 'N; s/(.*)\n(.*)/location: \1\/\2/'"
alias vpn-unset="unset http_proxy https_proxy all_proxy no_proxy"

# 数据库
alias beekeeper='cd ~/bin/beekeeper-studio && yarn run electron:serve'

# 浏览器
function chrome() {
    open -a "Google Chrome" $1
}
export -f chrome
function firefox() {
    open -a "firefox" $1
}
export -f firefox

function extract () {
    if [ -f $1 ] ; then
        case $1 in
            *.tar.bz2)   tar xvjf $1    ;;
            *.tar.gz)    tar xvzf $1    ;;
            *.bz2)       bunzip2 $1     ;;
            *.rar)       unrar x $1       ;;
            *.gz)        gunzip $1      ;;
            *.tar)       tar xvf $1     ;;
            *.tbz2)      tar xvjf $1    ;;
            *.tgz)       tar xvzf $1    ;;
            *.zip)       unzip $1       ;;
            *.Z)         uncompress $1  ;;
            *.7z)        7z x $1        ;;
            *)           echo "don't know how to extract '$1'..." ;;
        esac
    else
        echo "'$1' is not a valid file!"
    fi
}

function mkcd() {
	mkdir $1 && cd $1
}


# Intuitive map function
# For example, to list all directories that contain a certain file:
# find . -name .gitattributes | map dirname
alias map="xargs -n1"

# Kubernetes
alias ksh='kubectl exec -it $(kubectl get pod -o name | fzf) -- sh'
# Kuberntes plugins
alias kubens="kubectl ns"
alias kubectx="kubectl ctx"
alias kubeai="kubectl-ai --model gemini-2.5-flash-preview-04-17"
# Kind
alias kind-new="kind create cluster --name"
alias kind-del="kind delete cluster --name"

# Tmux
tmux-pop() {
    local name="${1:-$(basename "$PWD" | tr . _)}"

    if [ -z "$TMUX" ]; then
        tmux new-session -A -s "$name" -c "$PWD"
        return
    fi

    tmux has-session -t "$name" 2>/dev/null
    if [ $? != 0 ]; then
        tmux new-session -ds "$name" -c "$PWD"
    fi

    tmux switch-client -t "$name"
}
alias t="tmux ls"
alias tp="tmux-pop"
alias tpd="tp default"


######################################################
# 自动命令输出
######################################################
# echo -e "shell: $SHELL"
# nvm use stable | awk '{printf "%s %s %s %s\n", $3, $4, $5, $6}' # 输出当前使用的 node/npm 版本号
# inetip


######################################################
# 启动工具
######################################################
# Tmux 自动 attach
# if command -v tmux &> /dev/null && [ -z "$TMUX" ]; then
#   tmux attach -t default || tmux new -s default
# fi

# zoxide 初始化
eval "$(zoxide init bash)" 


######################################################
# 命令提示符配置
######################################################
RED='\[\e[0;31m\]'
PURPLE='\[\e[1;35m\]'
GREEN='\[\e[0;32m\]'
RESET='\[\e[0m\]'
PS1="\n${RED}\u ${PURPLE}\w ${GREEN}\$(vcprompt)\n${RESET}=> "
# Kubernetes PS1
source "/opt/homebrew/opt/kube-ps1/share/kube-ps1.sh"
PS1='\n$(kube_ps1)'$PS1

# Ruby
export PATH="$HOME/.rbenv/bin:$PATH"
eval "$(rbenv init - bash)"

# Python
if command -v pyenv >/dev/null 2>&1; then
  eval "$(pyenv init - bash)"
fi

export PATH="$PATH:/Users/luca/.foundry/bin"

# 自定义提示音
alias can="afplay ~/bin/OpenTheCan.mp3"

. "/Users/luca/.acme.sh/acme.sh.env"

. "$HOME/.local/bin/env"

# pnpm
export PNPM_HOME="/Users/luca/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end
alias fixime='pkill -9 TextInputMenuAgent; pkill -9 SCIM; pkill -9 inputmethod'

# Added by Kiri: its docker and kiri commands (kiri setup --uninstall removes this)
case ":$PATH:" in *":$HOME/.kiri/bin:"*) ;; *) export PATH="$PATH:$HOME/.kiri/bin" ;; esac
. "$HOME/.cargo/env"


# Added by Antigravity CLI installer
export PATH="/Users/luca/.local/bin:$PATH"
