#!/bin/bash

echo "Ingrese un número:"
read n

fact=1

for ((i=1; i<=n; i++)); do
    fact=$((fact * i))
done

echo "El factorial de $n es $fact"