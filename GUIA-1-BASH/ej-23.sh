#!/bin/bash

echo "Ingrese un número natural:"
read n

for ((i=1; i<=n; i++))
do
    mkdir "carpeta$i"
done

echo "Se crearon $n carpetas."