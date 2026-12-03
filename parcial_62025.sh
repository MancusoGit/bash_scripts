#!/bin/bash

if [ $# -lt  1  ]; then 
	exit 1
fi

for user in "$@"; do 

	info_usuario=$(grep "^$user:" /etc/passwd 2>/dev/null)

	if [ ! -z  "$info_usuario" ]; then

		nombre_usuario=$(echo "$info_usuario" | cut -d: -f1)

		echo "nombre de usuario: $nombre_usuario"

		home_dir=$(echo "$info_usuario" | cut -d: -f6)

		if [ -z "$home_dir" ] || [ ! -d "$home_dir" ]; then
			
			echo "Sin HOME"
			echo "cantidad de archivos .docx: 0"
			
		else

			cant_archivos=$(find "$home_dir" -type f -name "*.docx" 2>/dev/null | wc -l)
			echo "ruta al directorio personal: $home_dir"
			echo "cantidad de archivos .docx: $cant_archivos"

		fi
	
	fi

done

exit 0



