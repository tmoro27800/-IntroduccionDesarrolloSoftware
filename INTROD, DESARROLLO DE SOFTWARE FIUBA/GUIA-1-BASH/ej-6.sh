#!/bin/bash

echo "Ingrese un numero"
read n
if [ $n -gt 0 ]; then

    echo "El numero $n es mayor a 0"

elif [ $n -lt 0 ]; then

    echo "El numero $n es menor a 0"

elif [ $n -eq 0 ]; then

    echo "El numero es igual a 0"

else 

    echo "Esto no es un numero"

fi