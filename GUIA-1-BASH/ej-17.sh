#!/bin/bash

# Ordenar DNIs de mayor a menor (más joven → más viejo)
for dni in "$@"
do
    echo "$dni"
done | sort -nr

