#!/bin/bash

echo "Ingrese su edad"
read edad

if [[ $edad -gt 17 && $edad -lt 101 ]]; then

    echo "Eres mayor de edad"

elif [[ $edad -lt 18 && $edad -gt 0 ]]; then

    echo "Eres menor de edad"

else
    
    echo "EDAD INVALIDA"

fi

#COMPLETADO
