#!/bin/bash

if [ -z $1 ]; then
    echo "ERROR, El script requiere de un parametro 1"
fi

if [ -z $2 ]; then
    echo "ERROR, El script requiere de un parametro 2"
fi

if [ $1 == $2 ]; then
    echo "CORRECTO, La clave es correcta"
else
    echo "ERROR, La clave no es correcta"
fi
#COMPLETADO
