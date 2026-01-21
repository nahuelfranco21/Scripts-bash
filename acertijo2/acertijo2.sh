#!/bin/bash

archivo_canciones=$1
archivo_venganza=$2

regex_comienzo='[A-Z][a-z]'
regex_vocales_consecutivas='[aeiou]{3,}'
regex_numeros='[0-9]'

>"$archivo_venganza"

leer_palabras_linea(){

	export num_palabras=0
	for palabras in $linea
	do
		num_palabras=$((num_palabras + 1))
	done

	if [ "$num_palabras" -lt 5 ]
	then
		echo "$linea" | rev
	else
		echo "$linea"
	fi
}

grep -E "$regex_comienzo" "$archivo_canciones" | grep -Ev "$regex_vocales_consecutivas" | grep -Ev "$regex_numeros" | sed 's/[aeiou]/X/g' |

while read linea
do
	leer_palabras_linea "$linea" >> "$archivo_venganza"
done