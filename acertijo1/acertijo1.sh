#!/bin/bash

archivo_registro=$1
archivo_pato=$2

regex_hora_impar='([01][0-9]|2[0-3]):[0-5][13579]'
regex_sala='7'
regex_mensaje='(resbaló.*barro|limpió.*pezuñas)'
regex_general=$(grep -E "$regex_hora_impar" "$archivo_registro" | grep -E "$regex_sala" | grep -Ei "$regex_mensaje" | head -n 1 | grep -Eo "$regex_hora_impar")

if [[ "$regex_general" ]]
then
	hora=$(echo "$regex_general" | grep -Eo "$regex_hora_impar")
	echo "Hora indicada para capturar a Pato: $hora" > "$archivo_pato"
fi