#!/bin/bash

# Validar que haya al menos 2 archivos
if [ "$#" -lt 2 ]; then
    echo "Error: Debe ingresar al menos 2 archivos"
    exit 1
fi

# Crear o limpiar el archivo de salida
> concatenados.txt

# Recorrer archivos
for archivo in "$@"
do
    if [ -f "$archivo" ]; then
        cat "$archivo" >> concatenados.txt
    else
        echo "Advertencia: $archivo no existe y será ignorado"
    fi
done

echo "Archivos concatenados en 'concatenados.txt'"