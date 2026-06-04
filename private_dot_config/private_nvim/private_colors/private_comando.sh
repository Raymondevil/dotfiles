#!/bin/bash

casa=".config/nvim/colors/trsun"
astro="${casa}/astrobot.vim"
p1bg="${casa}/p1bg.txt"
p2bg="${casa}/p2bg.txt"

if [[ -d "$casa" ]]; then
	cd "$casa" || exit 1
fi
_p=$(mktemp)
_cc=$(mktemp)
if [[ -f "$astro" ]]; then
	sed -n '37,221p' "$astro" | cut -d ' ' -f 6 | sed 's/NONE/NONE+/' >"$_p"
fi
cut -d '+' -f 1 | rw "$origi"

cut -d ' ' "$_p" -f 6
b bggui.txt
head -n 88 bggui.txt
head -n 88 bggui.txt >bg1gui.txt
cut -d '#' bg1gui.txt -f1
cut -d '#' guifg.txt -f1
cut -d '#' bg1gui.txt -f1
cut -d '#' bg1gui.txt -f1 | rw bg1gui.txt
wc -l bg1gui.txt
pastel random -n 88
pastel random -n 88 | pastel darken | paf hex
h pastel darken
pastel random -n 88 | pastel darken 0.6 | paf hex
pastel random -n 88 | pastel darken 0.6 | paf hex >colbg.txt
ls
paste bg1gui.txt colbg.txt
paste bg1gui.txt colbg.txt | rw bg1gui.txt
c bg1gui.txt | tr -d '\t'
c bg1gui.txt | tr -d '\t' | cut -d '+' -f 1
c bg1gui.txt | tr -d '\t' | cut -d '+' -f 1 | rw bg1gui.txt
ls
b bggui.txt
tail -n 88 bggui.txt >bg1gui.txt
c bg1gui.txt
tail -n 87 bggui.txt >bg1gui.txt
tail -n 89 bggui.txt >bg1gui.txt
c bg1gui.txt
tail -n 90 bggui.txt >bg1gui.txt
tail -n 91 bggui.txt >bg1gui.txt
tail -n 95 bggui.txt >bg1gui.txt
c bg1gui.txt
tail -n 92 bggui.txt >bg1gui.txt
c bg1gui.txt
# Uso: ./extraer_eventos.sh archivo.ics
archivo="$1"
if [[ -z "$archivo" || ! -f "$archivo" ]]; then
	echo "Uso: $0 archivo.ics"
	exit 1
fi
