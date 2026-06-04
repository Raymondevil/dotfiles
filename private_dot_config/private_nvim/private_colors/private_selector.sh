#!/usr/bin/env bash
#shellcheck disable=SC2068


if [ -z "$1" ]; then
    echo "Agrega un archivo"
    exit 1
else
    color=$(mktemp)
hextractor "$1" >  "$color"
fi
count=1
nlinea=$(cat "$color" | wc -l)

ver() {
    echo "$1" | pastel color | pastel format hex
}

#for i in ${!color[@]}; do
while read -r line; do
    echo "$count"; ver "$line"
count=$((count + 1))
done <"$color"
_si() {
    local si
    read -p "Quieres cambiar algun color si/no " si
    if [ "$si" == [s-S] ] || [ "$si" == [si-SI] ]; then
        return 0
    else
        return 1
    fi
}

secion() {
read -p "Quieres editar elige un numero: " numero

if [ "$numero" -le "$nlinea" ]; then
    sed -n "${numero}p" "$color"
fi
}
