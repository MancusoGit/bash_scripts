#!/bin/bash

if [ $# -ne 1  ]; then
	echo "se debe introducir 1 y solo 1 parametro al script"
	exit 2
fi

parametro="$1"

sleep 4

usuarios="/etc/passwd"

contador=0

logs="/var/log/archivo-encontrado-${parametro}.log"

touch "$logs" 2>/dev/null

while IFS=: read -r username contra uid gid gec home shell; do

	path_dir=$(find "$home" -type f -name "$parametro" 2>/dev/null)

	if [ -n "path_dir" ]; then 	
		echo "$path_dir" >> "$logs"
		contador=$((contador+1))
	fi
	
	if [ $contador -ge 10 ]; then 
		 break
	fi

done < "$usuarios"

exit 0
