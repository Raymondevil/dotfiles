#!/bin/bash

inicio() {
  if [ "$#" = 0 ]; then
    echo "Agrega un archivo"
    exit 1
  fi
}

argumento=()
argg() {
	# reset variable
	argumento=()

	# no arguments
	[ $# -gt 0 ] || return 1

	# parse arguments
	local a
	for a in "$@" ; do
		# if multiple options combined, split them
		if [[ $a =~ ^-[a-zA-Z0-9]+$ ]] ; then
			argumento+=($(echo "${a:1}" | grep -o . | sed 's/^/-/'))
		else
			# if syntax --option=value, split to --option value
			if [[ $a =~ ^--.*=.* ]] ; then
				argumento+=("$(echo "$a" | cut -d= -f1)" "$(echo "$a" | cut -d= -f2-)")
			else
				# forward argument
				argumento+=("$a")
			fi
		fi
	done
}
es_numero() {
	[[ $* =~ ^-?[0-9]+([.][0-9]+)?$ ]]
}
es_palabra() {
	[[ $* =~ ^-?[0-9]+$ ]]
}
sin_espacios() {
	local string=$*

	# test if text passed by stdin
	if [ ${#string} = 0 ] ; then
		if [ -t 0 ] ; then
			# empty text
			return 0
		else
			# get text from stdin
			while read -r string ; do
				# remove spaces before string
				string=${string#${string%%[![:space:]]*}}
				# remove spaces after string and return it
				echo "${string%${string##*[![:space:]]}}"
			done
		fi
	else
		# remove spaces before string
		string=${string#${string%%[![:space:]]*}}
		# remove spaces after string and return it
		echo "${string%${string##*[![:space:]]}}"
	fi
}

dir_vacio() {
	# test if directory exists
	[ -d "$*" ] || return 1

	# test if directory is empty
	local content
	# ls error means an access rights error
	content=$(ls -A "$*" 2> /dev/null) || return 2

	# directory is not empty
	if [ "$content" ] ; then
		return 3
	fi
}

diferencia() {
  if [ "$1" != "$2" ]; then
    return 0
  else
    return 1
  fi
}

igual () {
 if [ "$1" = "$2" ]; then
    return 0
  else
    return 1
  fi
}
color() {
	local color listo
	color=$(pastel random -n 1 | pastel format rgb)
	listo=$(echo "$color" | pastel format ansi-24bit)
	echo "$listo"
}

m_color() {
	local color listo can
  can="$1"
	color=$(pastel random -n ${can:-1} | pastel format rgb)
	listo=$(echo "$color" | pastel format ansi-24bit)
	echo -n "$listo"

}
dinero() {
	local num="$1"
	echo "$num" | sed ':a;s/\B[0-9]\{3\}\>/,&/;ta'
}
_days() {
date -d "${*//\"/}" +%A
}

lista_docu() {
	local nombre
	nombre="$1"
	shift

	local -a elemento
	mapfile -t "$elemento" < <("$@")
	eval "$nombre=(\"\${elemento[@]}\")"
}

ruta() {
	# usage error
	[ -n "$1" ] || return 1
	# get directory and file names
	local path directory=$(dirname "$*") file=$(basename "$*")
	# begin with '/': already an absolute path
	if [ "${directory:0:1}" = / ] ; then
		# test directory
			[ -d "$directory" ] || return 2
		path=$directory
	else
		# get absolute path of the parent directory
		# if path does not exists, error
		path=$(cd "$directory" &> /dev/null && pwd) || return 2
	fi

	# case of root path (basename=/)
	if [ "$file" != / ] ; then
		# case of the current directory (do not put /path/to/./)
		if [ "$file" != "." ] ; then
			# do not put //file if parent directory is /
			[ "$directory" = / ] || path+="/"
			path+=$file
		fi
	fi

	echo "$path"
}
