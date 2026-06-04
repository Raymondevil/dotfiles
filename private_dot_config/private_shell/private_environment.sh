# Environment variables
export EDITOR="nvim"
export MYVIMRC=~/.config/nvim/init.lua
# export BROWSER=qutebrowser
# Fzf
#export FZF_DEFAULT_COMMAND='fd --hidden --follow --exclude=.git --exclude=node_modules'
export FZF_DEFAULT_COMMAND='fd --hidden --follow --exclude=.git --exclude=node_modules'
export FZF_COMPLETION_TRIGGER=','
#export FZF_COMPLETION_TRIGGER=','
export FZF_DEFAULT_OPTS="--layout=reverse --info=inline --height=60% --multi --cycle --margin=1 --border=rounded"
export VISUAL="nvim"
#export FZF_CTRL_T_COMMAND='fd -t f -HF -E=.git -E=node_modules'
#export FZF_TMUX_OPTS='-p 90%'
export FZF_CTRL_R_OPTS="
  --reverse
  --cycle
  --info=right
  --color header:italic
  --header 'alt+s (pet new)'
  --preview 'echo {}' --preview-window down:3:hidden:wrap
  --bind '?:toggle-preview'
  --bind 'alt-s:execute(pet new --tag {2..})+abort'"
export PATH=$HOME/.local/bin:${HOME}/.gts:$PATH
export PATH=$HOME/.lib:$PATH
export GOPATH=${HOME}/.local/share/go
GOBIN=${GOPATH}/bin
export PATH=${GOBIN}:$PATH
export PATH=${HOME}/.local/share/cargo/bin:${HOME}/.cargo/bin:$PATH
export PATH=${HOME}/.local/npm/bin:$PATH
export PATH=${HOME}/.local/luarocks/bin:$PATH
# Tool configs
export WALK_MAIN_COLOR="#900090"
export WALK_OPEN_WITH="txt:nvim -N;go:nvim;md:glow -p"
# export WALK_STATUS_BAR="current_file + ' ' + Join" ""
export LESS='-R'
# export MANPAGER="less -R --use-color -Dd+g -Du+b"
export MANPAGER='nvim +Man!'
#export MANPAGER="bat -plman"
export TZ='America/Mazatlan'
PROMPT_DIRTRIM=2
#export LDFLAGS="-L/system/lib64"
GEM_HOME=${HOME}/.local/share/gem
GEM_PATH=${HOME}/.local/share/gem/bin
export PATH="${GEM_HOME}:${GEM_PATH}:$PATH"
#export LUA_PATH="${PREFIX}/share/lua/5.4/?.lua;${PREFIX}/share/lua/5.4/?/init.lua;${PREFIX}/lib/lua/5.4/?.lua;${PREFIX}/lib/lua/5.4/?/init.lua;./?.lua;./?/init.lua;${HOME}/.luarocks/share/lua/5.4/?.lua; ${HOME}/.luarocks/share/lua/5.4/?/init.lua"
#LUA_CPATH"'${PREFIX}/lib/lua/5.4/?.so;${PREFIX}/lib/lua/5.4/loadall.so;./?.so;${HOME}/.luarocks/lib/lua/5.4/?.so"
#export PATH=${LUA_PATH}:${LUA_CPATH}:$PATH
export WORK_SPACE="${HOME}/workspace"
#eval "$(direnv hook bash)"
