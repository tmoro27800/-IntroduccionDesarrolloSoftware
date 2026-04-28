# GUIA DE EJERCICIOS DE SQL

## FORMATO DE RESOLUCION
- **Enunciado:** El enunciado del ejercicio que explica que se pide
- **Resolucion query:** Se mostrara la query usada para mostrar lo pedido en el enunciado 

## EJERCICIOS

### Nivel 0 (Introductorios)

#### Ejercicio 1
**Enunciado:** Todas las bandas musicales con sus respectivos campos (todos).
**Resolución query:**
```sql
select * from bandas;
```

#### Ejercicio 2
Enunciado: Solo el nombre y el país de origen de todas las bandas.
Resolución query:

```sql
select nombre, pais_origen from bandas;
```
#### Ejercicio 3
Enunciado: El nombre y la fecha de creación de todas las bandas, ordenadas por fecha de creación (de más reciente a más antiguo).
Resolución query:

```sql
select nombre,fecha_creacion from bandas order by fecha_creacion desc;
```
#### Ejercicio 4
Enunciado: El nombre y el país de origen de todas las bandas que son del género "Rock".
Resolución query:

```sql
select nombre, pais_origen from bandas where genero = 'Rock';
```
#### Ejercicio 5
Enunciado: Todos los álbumes con sus respectivos campos (todos).
Resolución query:

```sql
select * from albumes;
```
#### Ejercicio 6
Enunciado: Solo el nombre y la duración de todos los álbumes, ordenados por orden alfabético de nombre (de A a Z).
Resolución query:

```sql
select nombre,duracion from albumes order by nombre ;
```
#### Ejercicio 7
Enunciado: El ranking y el nombre de todos los álbumes, ordenados de mejor (1) a peor ranking.
Resolución query:

```sql
select ranking, nombre from albumes order by ranking asc;
```
#### Ejercicio 8
Enunciado: El nombre y la duración de todas las canciones, ordenadas por duración (de más larga a más corta).
Resolución query:

```sql
select nombre,duracion from canciones order by duracion desc;
```
#### Ejercicio 9
Enunciado: El nombre y fecha de todos los conciertos, ordenados por fecha (de más antiguo a más reciente).
Resolución query:

```sql
select nombre,fecha from conciertos order by fecha asc;
```

### Nivel 1 (No me preocupo)

#### Ejercicio 10
Enunciado: El nombre y el país de origen de todas las bandas que tienen exactamente 5 integrantes.
Resolución query:

```sql
select nombre,pais_origen from bandas where cant_integrantes = 5;
```
#### Ejercicio 11
Enunciado: El nombre y la duración de todos los álbumes que tienen una duración mayor a 40 minutos.
Resolución query:

```sql
select nombre,duracion from albumes where duracion > 40;
```
#### Ejercicio 12
Enunciado: El nombre y la duración de todas las canciones que tienen una duración menor o igual a 3 minutos.
Resolución query:

```sql
select nombre,duracion from canciones where duracion <= 3;
```
#### Ejercicio 13
Enunciado: El nombre y la fecha de todos los conciertos que se realizaron en el país "Argentina".
Resolución query:

```sql
select nombre,fecha from conciertos a where a.pais = 'Argentina';
```
#### Ejercicio 14
Enunciado: El nombre y ranking de los mejores 7 álbumes de la historia (según fulanito), ordenados alfabéticamente por nombre (de A a Z).
Resolución query:

```sql
select nombre,ranking from albumes order by albumes.nombre asc limit 7;
```

### Nivel 2 (Vamos calentando)

#### Ejercicio 15
Enunciado: El nombre y ranking de las peores 5 canciones de la historia (según fulanito), ordenadas de peor a mejor ranking.
Resolución query:

```sql
select nombre,ranking from albumes order by albumes.ranking desc limit 5;
```
#### Ejercicio 16
Enunciado: El nombre de todos los álbumes de la banda The Beatles.
Resolución query:

```sql
select a.nombre from albumes a join bandas b on a.banda_id = b.id where b.nombre = 'The Beattles'; 
```
#### Ejercicio 17
Enunciado: El nombre de todas las bandas que tienen al menos un álbum lanzado antes o en el año 1980 (que no se repitan las bandas).
Resolución query:

```sql

```
#### Ejercicio 18
Enunciado: El nombre y la fecha de los conciertos que se realizaron en el país "Argentina" y que tuvieron lugar antes del año 2010.
Resolución query:

```sql
-- Aquí va tu query
```
#### Ejercicio 19
Enunciado: La suma de la duración de todas las canciones de la banda Queen.
Resolución query:

```sql
-- Aquí va tu query
```
#### Ejercicio 20
Enunciado: La suma de la duración de todos los álbumes de la banda The Rolling Stones.
Resolución query:

```sql
-- Aquí va tu query
```
#### Ejercicio 21
Enunciado: El nombre de los conciertos a los cuales asistió la banda Dire Straits.
Resolución query:

```sql
-- Aquí va tu query
```
#### Ejercicio 22
Enunciado: El nombre de las bandas que tienen al menos un álbum con una duración menor a 40 minutos (que no se repitan las bandas).
Resolución query:

```sql
-- Aquí va tu query
```

### Nivel 3 (Me pongo las pilas)

#### Ejercicio 23
Enunciado: El nombre de las bandas cuyos álbumes (todos) duran más de 50 minutos.
Resolución query:

```sql
-- Aquí va tu query
```
#### Ejercicio 24
Enunciado: El nombre de las canciones (con el nombre de su álbum) que pertenecen a álbumes lanzados después del año 2000. Ordenarlas por nombre de álbum (A–Z) y por cada álbum, por nombre de canción (Z–A).
Resolución query:

```sql
-- Aquí va tu query
```
#### Ejercicio 25
Enunciado: El nombre de las bandas con menos de 5 integrantes y de género "Rock Alternativo", cuyas canciones duran 4 o más minutos (todas ellas).
Resolución query:

```sql
-- Aquí va tu query
```
#### Ejercicio 26
Enunciado: El concierto con más bandas participantes, mostrando el nombre del concierto y la cantidad de bandas que participaron.
Resolución query:

```sql
-- Aquí va tu query
```
#### Ejercicio 27
Enunciado: El nombre de los álbumes cuyas bandas fueron al menos a un concierto en el país "Argentina", ordenados por ranking de mejor a peor.
Resolución query:

```sql
-- Aquí va tu query
```
#### Ejercicio 28
Enunciado: La cantidad de canciones que tiene cada banda, ordenadas de mayor a menor cantidad de canciones. Mostrar el nombre de la banda y la cantidad de canciones.
Resolución query:

```sql
-- Aquí va tu query
```

### Nivel 4 (Uy, qué está pasando?)

#### Ejercicio 29
Enunciado: El primer álbum de todas las bandas. Mostrar el nombre de la banda, del álbum y el año de lanzamiento. ¿Y para hacerlo con el último de cada banda?
Resolución query:

```sql
-- Aquí va tu query
```
#### Ejercicio 30
Enunciado: La cantidad promedio de integrantes de las bandas por cada género musical. Mostrar el género y la cantidad promedio de integrantes.
Resolución query:

```sql
-- Aquí va tu query
```
#### Ejercicio 31
Enunciado: El nombre de las bandas que participaron en todos los conciertos que ocurrieron en el país "Argentina".
Resolución query:

```sql
-- Aquí va tu query
```
#### Ejercicio 32
Enunciado: Las bandas cuyo promedio de duración de canciones es mayor a 5 minutos. Mostrar el nombre de la banda y el promedio de duración de sus canciones.
Resolución query:

```sql
-- Aquí va tu query
```
#### Ejercicio 33
Enunciado: El nombre de las bandas que no tienen conciertos registrados.
Resolución query:

```sql
-- Aquí va tu query
```
#### Ejercicio 34
Enunciado: El nombre y ranking de los álbumes que tienen todas sus canciones con un ranking peor o igual a 30.
Resolución query:

```sql
-- Aquí va tu query
```
#### Ejercicio 35
Enunciado: El nombre de las bandas que tienen a más de la mitad de sus canciones con un ranking peor o igual a 30. Mostrar también la cantidad de canciones rankeadas peor o igual a 30, así como el promedio de ranking de todas las canciones de la banda.
Resolución query:

```sql
-- Aquí va tu query
```
#### Ejercicio 36
Enunciado: El nombre de las bandas que no tienen ninguna canción dentro del TOP 10 de canciones (según fulanito). Mostrar también el promedio de ranking de todas las canciones de