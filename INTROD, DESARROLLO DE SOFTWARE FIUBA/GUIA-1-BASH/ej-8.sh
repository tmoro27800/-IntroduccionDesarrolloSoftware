#!/bin/bash

echo "Ingrese un numero"
read n

division=$(($n % 2))

if [ $division -eq 0 ]; then
    echo "El numero es par"
else
    echo "El numero es impar"
fi
