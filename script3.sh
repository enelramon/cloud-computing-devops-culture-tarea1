#!/bin/bash

# Integrantes
#   - Enel Almonte
#   - Aneury Reyes
#   - Leando Duran
#   - Eladio Rodriguez
#   - Daypher Montero

echo "$0"
echo "$#"
echo "$1 $2"

if [ "$#" -gt 2 ]; then
    shift 2 # remueve los dos primeros parametros
    for p in "$@"; do
        echo "$p"
    done
fi
