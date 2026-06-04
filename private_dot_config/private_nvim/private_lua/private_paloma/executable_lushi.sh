#!/usr/bin/env bash
_n() {
    
   local n brillo satura
   n=$((RANDOM%360 + 1))
   brillo=$(((n + 17) % 100))
   satura=$(((n - 37) % 100))
   echo "$n"
   echo "${brillo//-/}"
   echo "${satura//-/}"
    }
for i in {1..10}; do
    echo "$i"
     _n
done
