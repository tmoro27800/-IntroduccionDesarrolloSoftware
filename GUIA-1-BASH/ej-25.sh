#!/bin/bash

ls -lS | tail -n +2 | awk '{print $9}' > ordenados.txt

echo "Los nombres de los archivos ordenados por tamaño se guardaron en ordenados.txt"