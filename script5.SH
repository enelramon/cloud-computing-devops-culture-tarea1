#!/bin/bash

# Integrantes
#   - Enel Almonte
#   - Aneury Reyes
#   - Leando Duran
#   - Eladio Rodriguez
#   - Daypher Montero

# Obtenemos la fecha actual en formato año, mes, día
fecha=$(date +%Y%m%d)
echo "Fecha actual: $fecha"

# Iteramos sobre todos los archivos con extensión .JPG en el directorio actual
for archivo in *.jpg; do
    # Verificamos si el archivo existe para evitar errores si no hay archivos .jpg
    if [ -f "$archivo" ]; then
        # Renombramos el archivo añadiendo el prefijo con la fecha
        nuevo_nombre="${fecha}-${archivo}"
        mv "$archivo" "$nuevo_nombre"
        echo "Renombrado: $archivo -> $nuevo_nombre"
    else
        echo "No se encontraron archivos .jpg en el directorio actual."
    fi
done
