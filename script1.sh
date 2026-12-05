#!/bin/bash

# Integrantes
#   - Enel Almonte
#   - Aneury Reyes
#   - Leando Duran
#   - Eladio Rodriguez
#   - Daypher Montero

if [ "$#" -ne 1 ] ; then
    echo "Favor solo un parametro con la ruta."
    exit 1
fi

ruta="$1"

echo "$ruta"

if [ -f "$ruta" ] ; then
    echo "La ruta '$ruta' es un Fichero"
elif [ -d "$ruta" ] ; then
    echo "La ruta '$ruta' es un Directorio"
else
    echo "La ruta '$ruta' es un Otro tipo de fichero"
fi

ls -ld "$ruta"