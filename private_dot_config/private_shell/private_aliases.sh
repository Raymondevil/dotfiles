#!/bin/bash
alias cdjj='cd ~/workspace/javas/'
alias cdbb="cd ~/workspace/bash"

alias cdex='cd ~/workspace/expo'
alias tel='pastel'
alias cf='cd'
# Core
alias rty="nvim ~/.config/shell/lscolors.sh"
alias pan='pandoc'
alias ..="cd ../"
alias ...="cd ../../"
alias ....="cd ../../../"
alias .....="cd ../../../../"
alias 7zc="7z a -mx=9"
alias acp="advcp -gv"
alias amv="advmv -gv"
alias cp="cp -irv"
alias diff="diff --color=auto"
alias es="eza --icons -Ah -s=extension --group-directories-first"
#alias ls="eza -h -s=extension --group-directories-first --icons"
alias esl="eza --icons -AhlT -L=1 -s=extension --group-directories-first --git --git-ignore"
alias ess="eza --icons -AhlR -L=2 -s=extension --group-directories-first --git --git-ignore"
alias esa="eza -ahlT -L=2 -s=extension --group-directories-first --icons --git --git-ignore"
alias fd="fd -H"
alias fdir="find . -type d -name"
alias ffil="find . -type f -name"
alias lf='eza'
alias grep="grep --color=auto"
alias ls='ls --color=auto'
alias la='ls -A'
alias ll='ls -c'
alias lr="ezr"
alias lss='ls -c'
alias lt="ezt"
alias ldir="ls -d */"
alias ln="ln -sfnv"
alias md="mkdir -p"
alias mv="mv -iv"
alias rm="rm -irv"
alias rmf="rm -rf"
alias q="exit"
alias clima="curl wttr.in/tepic 2>&1"
alias bb='busybox'
alias cdpp='cd ~/workspace/python/'
alias fwjav='cd ~/workspace/javas/'
# Git
alias g="git"
alias fwork='cd ${HOME}/workspace/'
alias dar='direnv allow \.'
alias ga="git add"
alias gaa='git add --all'

alias gbrr="git for-each-ref --count=30 --sort=-committerdate refs/heads/ --format='%(refname:short)'"

alias gc="git commit -m"
alias gca="git commit --all -m"
alias gcam='git commit --all --message'
alias gcma="git commit --amend -m"
alias gcman="git commit --amend --no-edit"
alias gcmn="git add . && git commit --amend --no-edit"

alias gcl='git config --list'

alias gcp='git cherry-pick'
alias gcpa='git cherry-pick --abort'
alias gcpc='git cherry-pick --continue'

alias gd='git diff'
alias gdh="git diff HEAD"
alias gds='git diff --staged'
alias gdw='git diff --word-diff'

alias gg="lazygit"

alias ghkey='gh ssh-key add ~/.ssh/id_ed25519.pub --title "$(hostname)" --type signing'
alias ghpd="pr_diff"
alias ghpf="pr_files"
alias ghpr="gh pr create"
alias ghrc="gh repo clone"
alias ghrd="gh repo edit -d"
alias ghrh="gh repo edit -h"
alias ghro="gh repo view --web"
alias ghrr="gh repo rename"
alias ghrs="gh release create"
alias ghrt="gh repo edit --add-topic "
alias ghrv="gh repo edit --accept-visibility-change-consequences --visibility "

alias gl="git pull --rebase --autostash"

alias glog='git log --graph --pretty="%Cred%h%Creset -%C(auto)%d%Creset %s %Cgreen(%ad) %C(bold blue)<%an>%Creset" --date=short'
alias glogf='git log --graph --pretty="%Cred%h%Creset -%C(auto)%d%Creset %s %Cgreen(%ar) %C(bold blue)<%an>%Creset" --stat'

alias gmv="git mv"
alias gmx="git merge -X ours"

alias gp="git push"
alias gpF='git push --force'
alias gpf='git push --force-with-lease --force-if-includes'
alias dw='direnv allow .'
alias grb='git rebase'
alias grba='git rebase --abort'
alias grbc='git rebase --continue'
alias grbi='git rebase --interactive'
alias grbo='git rebase --onto'
alias grbq='git rebase --quit'
alias greb="git rebase --interactive --autostash --keep-empty --no-autosquash --rebase-merges main"

alias grev='git revert'
alias greva='git revert --abort'
alias grevc='git revert --continue'

alias grH='git reset --hard origin/main'
alias grhh='git reset --hard'
alias grhk='git reset --keep'
alias grhs='git reset --soft'

alias grm='git rm'
alias grmc='git rm --cached'

alias gra='git remote add'
alias grrm='git remote remove'
alias grset='git remote set-url'

alias gsb='git status --short --branch'
alias gsd="git status -s && git diff HEAD"
alias gsv="git status -v"
alias gss="git status -s"
alias gss='git status --short'
alias gst='git status'

alias gsh='git show'

alias gsta='git stash push'
alias gstaa='git stash apply'
alias gstall='git stash --all'
alias gstc='git stash clear'
alias gstd='git stash drop'
alias gstl='git stash list'
alias gstp='git stash pop'

alias gsui='git submodule update --init --recursive'
alias gsu='git submodule update --remote --merge'
alias gsuc='git clone --recurse-submodules'
alias gsus='git submodule foreach "git status"'
alias gsup='git push --recurse-submodules=on-demand'

alias gsm='git switch main'
alias gssm='git stash push && git switch main'
alias gsp='git switch -'
alias gsw='git switch'
alias gswc='git switch --create'

alias gtop='cd "$(git rev-parse --show-toplevel)"'
alias gwip='git add -A; git rm $(git ls-files --deleted) 2> /dev/null; git commit --no-verify --no-gpg-sign --message "--wip-- [skip ci]"'
alias gwipe='git reset --hard && git clean --force -df'

# Editor
alias e='nvim $(fzf)'
alias vg="grep_open"
alias vc="changed_files"
alias vr="review_changes"
alias vb="binary_edit"

# Configs
alias alia='"$EDITOR" ~/.config/shell/aliases.sh'
alias bashc='"$EDITOR" ~/.bashrc'
alias enva='"$EDITOR" ~/.config/shell/environment.sh'
alias func='"$EDITOR" ~/.config/shell/functions.sh'
alias nvimc="nvim ~/.config/nvim/init.lua"
alias vic="nvim ~/.config/nvim/init.lua"
alias vip="cd ~/.config/nvim/lua/plugs/"
alias vimc="vim ~/.vimrc"

# General
alias files="fzf --preview 'bat --color=always --style=numbers --line-range=:500 {}'"
alias heic_to_jpg="magick mogrify -format jpg *.HEIC"
alias mlc="npx markdown-link-check -pvq"
alias serv="npx live-server --port=1234 ."
alias tmux="tmux -u"
alias tmuxm="tmux new-session \; split-window -h \; split-window -v \; attach"

# Languages

# Package Manger
alias npi="npm install"
alias npr="npm run"
# System
alias shag='eval "$(ssh-agent -s)"'
alias syss="systemctl status"
alias systa="systemctl start"
alias systo="systemctl stop"
# {{{
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias :q='exit'
alias P='pkg list-all'
alias A='pkg list-all'
alias T='muuestras'
alias ai='aichat'
alias apu='yes | pkg up'
alias asd='yes | pkg install'
alias asr='yes | pkg uninstall'
alias b='bat --style=auto --no-paging --chop-long-lines'
alias bbnm='nvim ~/.bashrc'
alias bin='cd ${PREFIX}/bin && ls '
alias bnm='nvim ~/.bash_aliases'
alias chm='chmod 766'
alias chmo='chmod 700'
alias chulet='nvim ~/.chuleta'
alias cs='printf "\033c"'
alias curld='curl -A "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/44.0.2403.157 Safari/537.36"'
alias curlh='curl -sILX GET'
alias curlm='curl -A "Mozilla/5.0 (iPhone; CPU iPhone OS 6_1_3 like Mac OS X) AppleWebKit/536.26 (KHTML, like Gecko) CriOS/28.0.1500.12 Mobile/10B329 Safari/8536.25"'
alias cp='cp -r'
alias cvb='nvim ~/.config/nvim/init.lua'
alias diff='diff --color=auto'
alias doo='cd ~/storage/downloads && ls'
alias dvvb='rm -R -f ~/.local/share/vifm/Trash/'
alias etc='cd ${PREFIX}/etc && ls'
alias lo='eza --icons '
alias ff='ffmpeg -i'
alias figl='figlet'
alias grep='grep --color=auto'
alias gtt='gtt -dst spanich -src English'
alias h2='html2text'
alias hee='bat --paging=never --plain --language=help'
alias jjk='bat --paging=never --plain --language=javascript'
alias his='history'
alias ip='ip -color'
alias l1='ls -1F --group-directories-first'
alias l1m='ls -1F --group-directories-first | more'
alias la='ls -a'
alias ls='ls --color=auto'
alias lsl='ls -lh'
alias lsr='ls -R --color=auto'
alias mkdir='mkdir -p -v'
alias p='termux-clipboard-get >'
#alias bu='busybox'
alias paf='pastel format'
alias pal='pastel list'
alias pac='pastel color'
alias pdg='pdfgrep --color=auto'
alias pe='pet list'
alias pec='pet clip'
alias pesh='pet search'
alias pgs='ping -c 10 google.com'
alias pkgi='pkg install -y'
alias pkgr='pkg unistall -y'
alias pkgs='pkg show'
alias pkgl='pkg list-installed'
alias pkgu='yes | pkg up'
alias pkl='pkg list-installed'
alias play='asciinema play'
alias r='rm $(fzf)'
alias rgb='batgrep --paging=never'
alias rm='rm -fr'
alias sa='cd ~/storage/shared/ && ls'
alias nvcd='cd ~/.config/nvim/'
alias sart='cd ${PREFIX}/share && ls'
alias so='source ${HOME}/.bashrc'
alias apistar='termux-api-start'
alias apistop='termux-api-stop'
alias t-color='nvim ~/.termux/colors.properties'
alias tu='sudo su'
alias tutu='nvim ${HOME}/.chuleta'
alias vas='cd ${PREFIX}/var && ls'
alias cdlu='cd ~/.config/nvim/lua/'
alias vh='nvim $(fzf)'
alias vui='cd ${HOME}/.local/share/nvim/'
alias vv='vim'
alias vvbn='vifm \.'
alias vz='nvim ~/.x'
alias wget='wget -c'
alias wsca='termux-wifi-scaninfo'
#}}}
alias gru='grun --shell'
alias ips='sudo ip addr show wlan0'
alias tchroot='termux-chroot'
alias prmm='nvim ~/.lib/miprompt.sh'
alias diff='diff --color=auto'
alias c='bat --style=plain --no-paging --chop-long-lines'
alias fd="fd -H"
alias fdir="find . -type d -name"
alias ffil="find . -type f -name"
alias grep="grep --color=auto"
alias lf="eza"
#alias ll="ezl"
#alias lr="ezr"
#alias lt="ezt"
alias ldir="ls -d */"
alias ln="ln -sfnv"
alias v='nvim'
alias rw='sponge'
alias nserv='npx serve dist'
alias chel='cd ${HOME}/.config/shell'
alias fmt="fmt -u -c -g '62' -w '70'"
alias rr="NVIM_APPNAME=rnvim nvim"
alias t-op='termux-open'
alias t-ser='termux-share'
alias tcop='termux-chroot64'
#alias apistop='termux-api-stop'
#alias apistop='termux-api-stop'

