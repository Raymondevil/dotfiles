#!/bin/bash
# Functions

# copy authy token
auth() {
	mambembe-cli get-token -s "$@" | fzf --reverse -0 -1 | rg -oP 'Token: "\K\d+' | $CLIPCOPY
}

# cd into dir and list contents
lc() {
	cd "$1" && la "$2"
}

# Make directory and cd into it
mcd() {
	mkdir -p -- "$1" && cd -P -- "$1"
}

# kill all tmux sessions
tmux-clean() {
	tmux list-sessions | grep -E -v '\(attached\)$' | while IFS='\n' read line; do
		tmux kill-session -t "${line%%:*}"
	done
}

# Execute command in directory
xin() {
	(cd "${1}" && shift && ${@})
}

# show files which contain a term
grep_open() {
	local editor="$EDITOR"
	if [ "$EDITOR" = "vim" ] || [ "$EDITOR" = "nvim" ]; then
		local editor="$EDITOR +/\"$1\" +'norm! n'"
	fi
	rg -l "$1" | fzf --bind "enter:execute($editor + {})"
}

# review changed files on this branch
review_changes() {
	local base_branch="${1:-}"

	if [ -z "$base_branch" ]; then
		base_branch=$(git symbolic-ref refs/remotes/origin/HEAD 2>/dev/null | sed 's@^refs/remotes/origin/@@')
		[ -z "$base_branch" ] && base_branch="main"
	fi

	git diff --name-only "$base_branch"...HEAD | fzf \
		--preview "git diff $base_branch...HEAD -- {} | delta --width \$FZF_PREVIEW_COLUMNS" \
		--bind "enter:execute($EDITOR {})"
}

# show staged and unstaged file changes
changed_files() {
	git status --short | awk '{print $2}' | fzf \
		--preview "git diff --cached -- {} | delta --width \$FZF_PREVIEW_COLUMNS && git diff -- {} | \
        delta --width \$FZF_PREVIEW_COLUMNS && git diff --no-index -- /dev/null {} | delta --width \$FZF_PREVIEW_COLUMNS" \
		--bind "enter:execute($EDITOR {})"
}

# Show diff for argument PR number for current repo
pr_diff() {
	gh pr diff "$1" | delta
}

# Show PR files for argument PR number for current repo
pr_files() {
	gh pr diff "$1" --name-only | fzf \
		--bind "enter:execute($EDITOR {})"
}

# edit a binary file in path, useful for editing executables/symlinked scripts
binary_edit() {
	local bin=""
	bin=$(which "$1")
	if [ -z "$bin" ]; then
		echo "Binary not found in path"
		return 1
	fi
	$EDITOR "$bin"
}

# ex - archive extractor
ex() {
	if [ -f "$1" ]; then
		case $1 in
		*.tar.bz2) tar xjf "$1" ;;
		*.tar.gz) tar xzf "$1" ;;
		*.bz2) bunzip2 "$1" ;;
		*.rar) unrar x "$1" ;;
		*.gz) gunzip "$1" ;;
		*.tar) tar xf "$1" ;;
		*.tbz2) tar xjf "$1" ;;
		*.tgz) tar xzf "$1" ;;
		*.zip) unzip "$1" ;;
		*.Z) uncompress "$1" ;;
		*.7z) 7z x "$1" ;;
		*) echo "'$1' cannot be extracted via ex()" ;;
		esac
	else
		echo "'$1' is not a valid file"
	fi
}

# Runs when tab is pressed after ,
_fzf_comprun() {
	local command=$1
	shift

	case "$command" in
	cd) fzf "$@" --preview 'eza -Tl --group-directories-first --icons --git -L 2 --no-user {}' ;;
	nvim) fzf --preview 'bat --color=always --style=numbers --line-range=:500 {}' ;;
	vim) fzf --preview 'bat --color=always --style=numbers --line-range=:500 {}' ;;
	*) fzf "$@" ;;
	esac
}

# colorized man output
# show colored text
#{{{

mp4() {
	for i in *.mp4; do ffmpeg -i "$i" -ab 320k "${i%.*}.mp3"; done
}

webm() {
	for i in *.webm; do ffmpeg -i "$i" -ab 320k "${i%.*}.mp3"; done
}

paque() {
	for pkg in $(apt-cache pkgnames | sort -u | grep -v '^lib|static'); do
		echo -e "$(apt-cache show $pkg | grep 'Package:\|Description:\|Homepage:')\n"
	done
}

muuestras() {
	local LS_COLORS
	for theme in $(vivid themes); do
		echo "Theme: $theme"
		LS_COLORS=$(vivid generate $theme)
		ls
		echo
	done
}

ftran() {
	local file new_name
	file="$1"
	new_name="esp_${file}"
	if [ -f "$new_name" ]; then
		rm "$new_name"
	fi
  echo "empezando"
	trans :es file://"$file" -no-pager -no-warn -no-auto >> "$new_name"
  echo "terminamos"
}

opi() {
	cp -r -f "$*" /sdcard/
}

#}}}

# herramientas.sh

#
#    file="$@"
##   ext=${file##*.}
#  parse "$@"
#    if [[ "$ext" =~ "md" ]]; then
#        glow "${FLAGS[@]}" "${PARAMS[@]}"
#    else
#        bat "${FLAGS[@]}" --style=plain --no-paging --chop-long-lines "${PARAMS[@]}"
#    fi
ftrans() {
	local ingles="$1"
	local pdir=$(realpath "$ingles")
	local dir=${pdir##*/}
	rem=$(mktemp)
	if [[ "$#" == 0 ]]; then
		echo "Agrega un archivo"
		exit 1
	elif [[ -f "$ingles" ]]; then
		trans :es -b -no-warn -no-autocorrect file://"$ingles" 2>&1 >>"$rem"
		mv "$rem" "${dir}/${ingles}.esp"
	fi
}
function lk {
	cd "$(walk --preview --icons "$@")"
}

h() {
	local comando="$*"
	help_options=("--help" "-help" "-h" "help")

	es_ayuda() {
		local salida="$*"
		if echo -e "$salida" | grep -Ei "uso|Usage|sintaxis|options" >/dev/null; then
			return 0
		else
			return 1
		fi
	}

	for opt in ${help_options[@]}; do
		salida=$(eval "$comando" "$opt" 2>&1)
		if es_ayuda "$salida"; then
			echo "'$comando' '$opt'"
			echo -e "$salida" | bat --paging=never --plain --language=help
			break
		fi
	done

}
he() {
	"$@" --help 2>&1 | hee
}

ffg() {
	fzf --height 90% --layout reverse --info inline --border \
		--bind 'ctrl-/:change-preview-window(50%|hidden|)' --prompt="∫" \
		--marker=">" --pointer="◆" --separator="─" --scrollbar="│" \
		--bind=ctrl-a:select-all,ctrl-d:deselect-all \
		--preview "bat --style=numbers --color=always --line-range=:200 {}" \
		--preview-window 'right:70%' --preview 'bat --color=auto --style=header,grid --line-range :500 {}'
}

sxt() {
	mv "$1" "${1%.*}"

}
shet() {
	curl https://cheat.sh/"$@"
}

# Function that creates and enters in one go
mkcd() {
    mkdir -p "$1"
    cd "$1" || exit 1
}

function prev() {
    local hist PREV
    hist=$(history | tail -n2 | head -n1)
  PREV=${hist//[0-9]* /}
#    PREV=$(echo "$hist" | sed 's/[0-9]* //')
sh -c "pet new $(printf %q "$PREV")"
}

function pet-select() {
  local pre post comand result PREV
  pre=${READLINE_LINE:0:$READLINE_POINT} # left from cursor
  post=${READLINE_LINE:$READLINE_POINT} # right from cursor
  comand=$(echo "${pre//*/}" | awk '{print $1}') # real current cmd
  test "${pre: -1}" = " " || pre+=" " # append blank if cursor is directly after cmd
  if [ ${#comand} -gt 0 ]; then
    # pet for the specific cmd and remove unneeded "command | sudo mycmd"
    result="$(pet search -t "$comand" | sed "s/^\([^|]*|\s*\)\{0,1\}\(sudo\s\s*\)\{0,1\}\s*\b$comand\b\s*//")"
    echo "$result"
  else
    result="$(pet search)" # global search if no cmd before cursor
    echo "$result"
  fi
  READLINE_LINE="$pre$result"
  READLINE_POINT=${#READLINE_LINE}
  READLINE_LINE+="$post"
}
bind -x '"\C-x\C-r": pet-select'

sincro() {
    local carpeta archivo IFS i
    IFS=$
    carpeta='/data/data/com.termux/files/home/storage/shared/Autosync'
    archivo=("$@")
    for i in ${archivo[@]}; do 
        cp -r -f "$i" "$carpeta"
done

}
lush() {
local  LUSH_NAME=$(basename $(pwd))
  local GIT_NAME=$(git config user.name)
  YEAR=$(date +"%Y")
  mv colors/lush_template.lua colors/$LUSH_NAME.lua
  mv lua/lush_theme/lush_template.lua lua/lush_theme/$LUSH_NAME.lua
  if command -v sed &> /dev/null; then
    sed -i "s/lush_template/$LUSH_NAME/g" colors/$LUSH_NAME.lua
    sed -i "s/COPYRIGHT_NAME/$GIT_NAME/g" LICENSE
    sed -i "s/COPYRIGHT_YEAR/$YEAR/g" LICENSE
    git add .
  else
    echo "Could not find sed, please manually replace 'lush_template' with '$LUSH_NAME' in colors/$LUSH_NAME.lua, and update the LICENSE file."
  fi
}
