#!/bin/bash

archivo_papiro=$1
archivo_mensaje=$2
archivo_backup="backup.txt"
archivo_temporal="temporal.txt"

cat "$archivo_papiro" > "$archivo_temporal"

sed -zi "s/\n//g" "$archivo_temporal"
sed -e "s/[^a-z]//Ig" -e "s/cueva/doblar/Ig" -e "s/secreta/izquierda/Ig" -e "s/pocos/despues/Ig" -e "s/metros/derecha/Ig" -e "s/arriba/delante/Ig" -e "s/atras/reversa/Ig" "$archivo_temporal" > "$archivo_mensaje"

rm "$archivo_temporal"
cat "$archivo_mensaje" > "$archivo_backup"