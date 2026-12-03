#!/bin/bash

usuarios="/etc/passwd"

while IFS=: read -r username contra uid gid gec home shell; do

	cant_grupos=$(id -nG "$username" 2>/dev/null | wc -w)

	if [ -z "$home" ] || [ ! -d "$home" ]; then 
		
		path_home="XXX"
		cant_arch="-1"
	
	else
		
		path_home="$home"
		cant_arch=$(find "$home" -name "*"  2>/dev/null | wc -l)

	fi

	cant_lineas=$(grep -rF "$username" /var/log 2>/dev/null | wc -l)
	
	echo "$username;$cant_grupos;$path_home;$cant_arch;$cant_lineas"

done < "$usuarios"

exit 0
