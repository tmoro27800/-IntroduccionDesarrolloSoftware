#!/bin/bash

echo "Ingrese la base del Rectangulo"
read bas
echo "Ingrese la altura del Rectangulo"
read alt
perimetro=$((bas*2+alt*2))
echo "El permitro del Rectangulo es: $perimetro"