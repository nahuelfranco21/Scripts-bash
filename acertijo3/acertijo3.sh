#!/bin/bash

archivo_entrada_infractores=$1
archivo_salida_infractores="infractores.txt"
archivo_tiempos_historicos="acertijo3.txt"
separador_archivo=','
separador_fechas='/'
archivo_temporal="temporal.txt"

> "$archivo_salida_infractores"

ordenar_archivo_por_puntaje_y_anio(){

	while read linea
	do
		echo "$linea" >> "$archivo_salida_infractores"
	done < "$archivo_entrada_infractores"

	sort -t "$separador_archivo" -k2.7,2.10n -k3,3n "$archivo_salida_infractores" -o "$archivo_salida_infractores"

}

leer_ultimo_anio(){

	local ultima_linea=$(tail -n 1 "$archivo_salida_infractores")
	local ultima_fecha=$(echo "$ultima_linea" | cut -d "$separador_archivo" -f2)
	local ultimo_anio=$(echo "$ultima_fecha" | cut -d "$separador_fechas" -f3)

	echo "$ultimo_anio"

}

guardar_mejores_tres_puntajes_de_cada_anio_y_general(){

	local ultimo_anio_archivo=$(leer_ultimo_anio)
	local primer_anio_a_guardar=$((ultimo_anio_archivo - 4))
	
	local anio_actual=0
	local contador=0

	while read linea
	do
		local fecha_rompio_leyes=$(echo "$linea" | cut -d "$separador_archivo" -f2)
		local anio=$(echo "$fecha_rompio_leyes" | cut -d "$separador_fechas" -f3)

		if [ "$anio" -ge "$primer_anio_a_guardar" ] && [ "$anio" -le "$ultimo_anio_archivo" ]
		then
			if [ "$anio" != "$anio_actual" ]
			then
				anio_actual="$anio"
				contador=0
			fi
			if [ "$contador" -lt 3 ]
			then
				echo "$linea" >> "$archivo_temporal"
				contador=$((contador + 1))
			fi
		fi
	done < "$archivo_salida_infractores"

	cat "$archivo_temporal" > "$archivo_salida_infractores"
	rm "$archivo_temporal"

	sort -t "$separador_archivo" -k3,3n "$archivo_entrada_infractores" | head -n 3 > "$archivo_tiempos_historicos"
}

ordenar_archivo_por_puntaje_y_anio
guardar_mejores_tres_puntajes_de_cada_anio_y_general