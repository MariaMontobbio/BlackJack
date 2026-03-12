#!/bin/bash

archivo="Baralla.txt"

lineas=$(wc -l < "$archivo")
carta=$((1 + RANDOM % $[lineas]))

linea_carta=$(sed -n "${carta}p" "$archivo")

echo -e "Te robas esta carta: $linea_carta"

sed -i "${carta}d" "$archivo"
