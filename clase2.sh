#!/bin/bash

echo -e "" > Baralla.txt
tipo_cartas=("picas" "diamntes" "trevol" "corazon")
index=0
while [ $index -ne 4 ]; do
	i=1
	while [ $i -ne 14 ]; do
		case $i in
			1)
				echo -e "A ${tipo_cartas[$index]}" >> Baralla.txt
				;;
			11)
				echo -e "J ${tipo_cartas[$index]}" >> Baralla.txt
				;;
			12)
				echo -e "Q ${tipo_cartas[$index]}" >> Baralla.txt
				;;
			13)
				echo -e "K ${tipo_cartas[$index]}" >> Baralla.txt
				;;
			*)
				echo -e "$i ${tipo_cartas[$index]}" >> Baralla.txt
				;;
		esac
		((i++))
	done
	((index++))
done
