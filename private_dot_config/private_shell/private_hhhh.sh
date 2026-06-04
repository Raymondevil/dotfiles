#!/bin/bash
planti="${HOME}/.config/shell/plantilla.sh"
lscolor=$(mktemp)
mapfile -t exten < "$planti"

echo "${#exten[@]}"
totak=${#exten[@]}
d_tp=$(mktemp)
  rechaza=("2" "3" "7" "8" "9" "14" "16" "20")
n=16
count=15
until [ $count -ge "$totak" ]; do
    echo "$count"

    pastel random -n "$n" | pastel format ansi-24bit >> "$d_tp"
      # color+=($(echo "$_cmd"))
    count=$((count + n))
done
 lineas=$(cat "$d_tp" | wc -l) 

 compa() {
if [ "$1" != "$2" ]; then
echo "estan igual"
# return 0
else
  t=$(($1 - $2))
 echo "faltaron $t"
   pastel random -n "$t" | pastel format ansi-24bit >> "$d_tp"
fi
}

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

