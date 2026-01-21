#!/bin/bash

archivo_pagina=$1
veces_mabel=$2
archivo_lector_clave=$3

palabra_a_buscar='misterio'

grep -woi "$palabra_a_buscar" "$archivo_pagina" | wc -w "$palabra_a_buscar" > "$archivo_lector_clave"

calcular_facto_mabel(){

	local factorial=1
	local numero=$veces_mabel
	while [ $numero -gt 0 ]
	do
		factorial=$((factorial*numero))
		numero=$((numero-1))
	done

	echo "$factorial" >> "$archivo_lector_clave"

}

calcular_fibo_mabel(){

	local numero=$veces_mabel
	local primer_num=0
	local segundo_num=1
	local fibonacci=0

	for ((i=2; i<=numero; i++))
	do
		fibonacci=$((primer_num + segundo_num))
		primer_num=$segundo_num
		segundo_num=$fibonacci
	done

	echo "$fibonacci" >> "$archivo_lector_clave"

}

if [ $(($veces_mabel %2)) -eq 0 ]
then
	calcular_facto_mabel $veces_mabel
elif [ "$veces_mabel" -eq 0 ] || [ "$veces_mabel" -eq 1 ]
then
	echo "1" >> "$archivo_lector_clave"
else
	calcular_fibo_mabel $veces_mabel
fi