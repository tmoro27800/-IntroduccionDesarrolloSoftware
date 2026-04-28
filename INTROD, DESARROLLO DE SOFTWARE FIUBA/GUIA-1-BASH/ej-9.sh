#!/bin/bash

echo "Ingrese su nombre"
read nombre

if [ $nombre == "manu" ]; then
    echo "Hola, Profe"
else
    echo "Hola, $nombre"
fi

