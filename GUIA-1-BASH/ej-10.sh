#!/bin/bash

echo "CLAIFICAR TRIANGULO"
echo "Ingrese el lado1"
read l1
echo "Ingrese el lado2"
read l2
echo "Ingrese el lado3"
read l3

if [[ $l1 -eq $l2 && $l2 -eq $l3 ]]; then
    echo "Es un Triangulo Equilatero"

elif [[ $l1 -eq $l2 || $l2 -eq $l3 || $l1 -eq $l3 ]]; then
    echo "Es un triangulo Isosceles"

else
    echo "Es un triangulo Escaleno"
fi

#COMPLETADO