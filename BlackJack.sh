#!/bin/bash

./clase2.sh

echo -e "Bienvenido al Black Jack"

suma_cartas=0

run=1
while [ $[run] -eq 1 ]; do
	echo -e "Quieres retirar una carta?"
	echo -e "1. SI"
	echo -e "2. NO"
	read opcion

	case $[opcion] in
		1)
			. ./robarCarta.sh
			echo -e "$linea_carta"
			valor_carta=$(echo "$linea_carta" | awk '{print $1}')
			case $[valor_carta] in
				A)
					suma_cartas=$[suma_cartas + 1]
					;;
				J|K|Q)
					suma_cartas=$[suma_cartas + 10]
					;;

				*)
					suma_cartas=$[suma_cartas + valor_carta]
					;;
			esac
			echo -e "$suma_cartas"
			;;
		2)
			echo -e "H"
			;;
		*)
			echo -e "Eso no es una opcion"
			;;
	esac
	run=0
done
