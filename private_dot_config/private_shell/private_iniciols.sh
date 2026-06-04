#!/usr/bin/env bash

planti="${HOME}/.config/shell/plantilla.sh"
original="${HOME}/.config/shell/lscolors.sh"
lscolor=$(mktemp)
c1=$(mktemp)
c2=$(mktemp)
c3=$(mktemp)
c4=$(mktemp)
colores=$(mktemp)
name=$(date +%H%M)
MAX=29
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
	cat "$1" | pastel sort-by --unique hue | pastel format rgb
}
_mix() {
	cat "$1" | pastel sort-by --random | pastel format ansi-24bit
}

_empare() {
	local temp=$(mktemp)
	local t=$(cat "$1" | wc -l)
	if [ "$t" != "$TOTAL" ]; then
		head -n "$TOTAL" "$1"
	fi
}
_corte() {
	cat "$1" | cut -c 6- | tr -d 'm'
}
_pegar() {
	paste -d ' ' "$1" "$2"
}
genera "$MAX" >"$colores"
while true; do
	i=$(cat "$colores" | wc -l)
	if [ "$TOTAL" -gt "$i" ]; then
		echo "Es vdrdadera generar color"
		genera "$MAX" >"$c1"
		echo "Generando complemento de color"
		_complem "$c1" >"$c2"
		_grad1 "$c1" >"$c3"
		echo "Generando girp de 75 grd  de color"
		_grad1 "$c2" >"$c4"
		echo "Generando girp de 75 grd  de color"
		cat "$c1" "$c2" "$c3" "$c4" >"$lscolor"
		_elimin "$lscolor" >>"$colores"
	else
		break
	fi

done

echo "Ya casi"
n_name="new-${name}.txt"
_empare "$colores" >"$lscolor"
_mix "$lscolor" >"$colores"
_corte "$colores" >"$lscolor"
_pegar "$planti" "$lscolor" >"$colores"
#_ultimo "$colores" >"$lscolor"
#echo -e "\n$FIN" >>"$lscolor"
cat "$colores" >"${PWD}/${n_name}"
dircolors --sh "$colores"
#>"${PWD}/${n_name}"
#cat "$colors" >"$original"
#cat "$colors" >"$original"
#cat "$colores"
#source ~/.bashrc
