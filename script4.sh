#• Escribid un script que copie un archivo sobre otro, garantizando que solo reciba dos parámetros.

#!/bin/bash

# Integrantes
#   - Enel Almonte
#   - Aneury Reyes
#   - Leando Duran
#   - Eladio Rodriguez
#   - Daypher Montero

if [ "$#" -ne 2 ] ; then
    echo "Favor solo dos parametros"
    exit 1
fi

origen="$1"
destino="$2"

if [ ! -f "$origen" ] ; then
    echo "El archivo origen no existe: '$origen'"
    exit 1
fi

if [ ! -f "$destino" ] ; then
    echo "El archivo destino no existe: '$destino'"
    exit 1
fi

cp "$origen" "$destino"
echo "El archivo '$origen' copiado a '$destino'"