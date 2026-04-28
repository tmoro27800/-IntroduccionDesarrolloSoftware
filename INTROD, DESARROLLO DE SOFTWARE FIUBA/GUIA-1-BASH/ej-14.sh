activo=1

while [ $activo -eq 1 ]; do
    echo "Ingrese un numero Par"
    read n

    resto=$((n % 2))
    if [ $resto -eq 0 ]; then
        activo=0
    else
        echo ""
    fi
done
echo "Se termino el bucle.."