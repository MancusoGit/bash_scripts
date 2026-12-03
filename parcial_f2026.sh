#!/bin/bash

if [ $# -lt 1 ]; then 

	exit 1

fi

 for user in "$@"; do
 	 
	info_user=$(grep "^$user:" /etc/passwd)
	 
	if [ -n "$info_user" ]; then 
	
		home=$(echo "$info_user" | cut -d: -f6)

		if [ -n "$home" ] && [ -d "$home" ]; then
		
			username=$(echo "$info_user" | cut -d: -f1)

			cant_dir=$(find "$home" -type d 2>/dev/null | wc -l)

			cant_arch=$(find "$home" -type f 2>/dev/null | wc -l)

			echo "nombre de usuario: $username"
			echo "cantidad de directorios en home: $cant_dir"
			echo "cantidad de archivos en home: $cant_arch"
			echo " "

		fi
	
	fi

done

exit 0
