#!/bin/bash
planti="${HOME}/.config/shell/plantilla.sh"
lscolor=$(mktemp)
c1=$(mktemp)
c2=$(mktemp)
c3=$(mktemp)
c4=$(mktemp)
g5=$(mktemp)
MAX=48
TOTAL=$(cat "$planti" | wc -l)



genera() {
pastel random -n "$1" | pastel format rgb
}

_complem() {
cat "$1" | pastel complement | pastel format rgb
}
_grad1() {
cat "$1" | pastel rotate 75 | pastel format rgb
}
_elimin() {
	local file="$1"
	local temp=$(mktemp)
cat "$file" | pastel sort-by --unique hue | pastel format rgb > "$temp"
cat "$temp" > "$file"
}
_mix() {
	local file="$1"
	local temp=$(mktemp)
cat "$file" | pastel sort-by --unique random | pastel format rgb > "$temp"
cat "$temp" > "$file"
}

cat "$1" | pastel  | pastel format rgb
cat "$1" | pastel  | pastel format rgb
cat "$1" | pastel  | pastel format rgb

compa "$lineas" "$totak"
echo "ya casi"
cat "$d_tp" | cut -c 6- | tr -d 'm' > "$lscolor"
rm "$d_tp"
fi


mapfile -t color < "$lscolor"

j=0
for i in ${!exten[@]}; do 
if [[ ${rechaza["$j"]} == "$i" ]]; then
  echo "${exten[$i]}" >> "$d_tp"
  ((j++))
else
  echo "${exten[$i]};${color[$i]}" >> "$d_tp"
fi
done
rm ~/.config/shell/prueva.sh

cat "$d_tp" > ~/.config/shell/prueva.sh

