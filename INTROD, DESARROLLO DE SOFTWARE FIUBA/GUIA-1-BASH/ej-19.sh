#!/bin/bash

echo "CREAR UN ARCHIVO CON LA FECHA ACTUAL"

fecha_actual=$(date)

touch "Fecha.txt"

echo "La fecha actual es: $fecha_actual" >> "Fecha.txt"