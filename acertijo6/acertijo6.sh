#!/bin/bash

archivo_pared=$1
codigo_secreto=$2

regex_numeros_por_X='[129]'
regex_numeros_por_guion='[08]'

sed -e "s/$regex_numeros_por_X/X/g" -e "s/$regex_numeros_por_guion/_/g" "$archivo_pared" > "$codigo_secreto"