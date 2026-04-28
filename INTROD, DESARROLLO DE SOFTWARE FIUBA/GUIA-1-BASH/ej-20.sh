#!/bin/bash

echo "ESCRIBIR RUTA EN ARCHIVO"

touch "ruta_actual.txt"
ruta=$(pwd)
echo "La ruta actual es: $ruta" >> "ruta_actual.txt"