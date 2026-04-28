#!/bin/bash

Activo=1
while [ $Activo -eq 1 ]; do
    echo "Ingrese un numero que represente a la dia de la semana"
    read dia
    case $dia in 
    1)
    echo "Lunes"
    Activo=0
    ;;
    2)
    echo "Martes"
    Activo=0
    ;;
    3)
    echo "Miercoles"
    Activo=0
    ;;
    4)
    echo "Jueves"
    Activo=0
    ;;
    5)
    echo "Viernes"
    Activo=0
    ;;
    6)
    echo "Sabado"
    Activo=0
    ;;
    7)
    echo "Domingo"
    Activo=0
    ;;
    esac
done

#COMPLETADO