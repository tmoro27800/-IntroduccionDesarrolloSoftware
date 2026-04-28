#!/bin/bash

echo "Ingrese su nombre:"
read nombre

echo "Ingrese su apellido:"
read apellido

echo "Ingrese su legajo:"
read legajo

echo "Ingrese su materia preferida:"
read materia

echo "Nombre: $nombre" > datos_alumno.txt
echo "Apellido: $apellido" >> datos_alumno.txt
echo "Legajo: $legajo" >> datos_alumno.txt
echo "Materia preferida: $materia" >> datos_alumno.txt

echo "Los datos fueron guardados en datos_alumno.txt"