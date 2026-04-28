
echo "CREAR N CANTIDAD DE ARCHIVOS"

echo "Ingrese la cantidad de archivos que quiere crear"
read n

for ((i=0; i<=n; i++)); do
    touch "Archivo_$i"
    echo "El usuario actual es: $USER" >> "archivo_$i"
done

#COMPLETADO