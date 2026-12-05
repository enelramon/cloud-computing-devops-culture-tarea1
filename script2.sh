#scribid un script que ejecute cierta acción en función de la extensión de un archivo que recibe como parámetro. Si se trata de un JPG, copiar dicho archivo en la carpeta ~/fotos. Si resulta ser de otro formato, avisar al usuario sin hacer nada.

#!/bin/bash

# Integrantes
#   - Enel Almonte
#   - Aneury Reyes
#   - Leando Duran
#   - Eladio Rodriguez
#   - Daypher Montero

if [ $# -eq 0 ]; then
    echo "Proporciona un archivo como parametro."
    exit 1
fi

archivo="$1"
extension="${archivo##*.}"

if [ "$extension" = "jpg" ] || [ "$extension" = "JPG" ]; then
    if [ ! -f "$archivo" ] ; then
        echo "El archivo '$archivo' no existe."
        exit 1
    fi

    mkdir -p ~/fotos
    cp "$archivo" ~/fotos/
    echo "Archivo copiado a ~/fotos/"
else
    echo "El archivo no es un JPG, no se realiza ninguna acción."
fi
