suma() {
    echo "Ingrese un numero 1"
    read n1
    echo "Ingrese un numero 2"
    read n2
    suma=$((n1+n2))
    echo "La suma es: $suma"
}

resta() {
    echo "Ingrese un numero 1"
    read n1
    echo "Ingrese un numero 2"
    read n2
    resta=$((n1-n2))
    echo "La resta es: $resta"
}

division() {
    echo "Ingrese un numero 1"
    read n1
    echo "Ingrese un numero 2"
    read n2

    if [ $n2 -eq 0 ]; then
        echo "Error no se puede calcular"
    else
        division=$((n1/n2))
        echo "La division es: $division"
    fi
}

multiplicacion() {
    echo "Ingrese un numero 1"
    read n1
    echo "Ingrese un numero 2"
    read n2

    multiplicacion=$((n1*n2))
    echo "La multplicacion es: $multiplicacion"
}

echo "BINEVENIDO A LA CALCULADORA"
echo "Elige una opcion"
echo "1-Suma"
echo "2-Resta"
echo "3-Division"
echo "4-Multiplicacion"
read opcion

if [ $opcion -eq 1 ]; then
    suma
elif [ $opcion -eq 2 ]; then
    resta
elif [ $opcion -eq 3 ]; then
    division
elif [ $opcion -eq 4 ]; then
    multiplicacion
else
    echo "Opcion INVALIDA"
fi
