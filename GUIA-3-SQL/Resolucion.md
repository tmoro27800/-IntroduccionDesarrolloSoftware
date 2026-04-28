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
select nombre from bandas a where exists(select 1 from albumes b where a.id = b.banda_id and b.lanzamiento <= 1980);
```
#### Ejercicio 18
Enunciado: El nombre y la fecha de los conciertos que se realizaron en el país "Argentina" y que tuvieron lugar antes del año 2010.
Resolución query:

```sql
select nombre, fecha from conciertos a where a.pais = 'Argentina' and fecha < 2010;
```
#### Ejercicio 19
Enunciado: La suma de la duración de todas las canciones de la banda Queen.
Resolución query:

```sql
select sum(duracion) from canciones a join bandas b on a.banda_id = b.id where b.nombre = 'Queen';
```
#### Ejercicio 20
Enunciado: La suma de la duración de todos los álbumes de la banda The Rolling Stones.
Resolución query:

```sql
select sum(duracion) from albumes a join bandas b on a.banda_id = b.id where b.nombre = 'The Rolling Stones' group by b.nombre;
```
#### Ejercicio 21
Enunciado: El nombre de los conciertos a los cuales asistió la banda Dire Straits.
Resolución query:

```sql
select nombre from conciertos a join conciertos_musicos b on a.id = b.concierto_id join bandas c on b.banda_id = c.id where c.nombre = 'Dire Straits';
```
#### Ejercicio 22
Enunciado: El nombre de las bandas que tienen al menos un álbum con una duración menor a 40 minutos (que no se repitan las bandas).
Resolución query:

```sql
select nombre from bandas a where exists(select 1 from albumes b where a.id = b.banda_id and b.duracion < 40);
```

### Nivel 3 (Me pongo las pilas)

#### Ejercicio 23
Enunciado: El nombre de las bandas cuyos álbumes (todos) duran más de 50 minutos.
Resolución query:

```sql
select nombre from bandas a where not exists(select 1 from albumes b where a.id = b.banda_id and b.duracion <= 50 );
```
#### Ejercicio 24
Enunciado: El nombre de las canciones (con el nombre de su álbum) que pertenecen a álbumes lanzados después del año 2000. Ordenarlas por nombre de álbum (A–Z) y por cada álbum, por nombre de canción (Z–A).
Resolución query:

```sql
select a.nombre as Cancion, b.nombre as Album from canciones a join albumes b on a.album_id = b.id where b.lanzamiento > 2000 order by b.nombre asc, a.nombre desc;
```
#### Ejercicio 25
Enunciado: El nombre de las bandas con menos de 5 integrantes y de género "Rock Alternativo", cuyas canciones duran 4 o más minutos (todas ellas).
Resolución query:

```sql
select a.nombre as Bandas from bandas a where a.cant_integrantes < 5 and a.genero = 'Rock Alternativo' and not exists(select 1 from canciones b where a.id = b.banda_id and b.duracion < 4);
```
#### Ejercicio 26
Enunciado: El concierto con más bandas participantes, mostrando el nombre del concierto y la cantidad de bandas que participaron.
Resolución query:

```sql
select a.nombre as Concierto, count(distinct(b.banda_id)) as CantidadBandas from conciertos a join conciertos_musicos b on b.concierto_id = a.id join bandas c on b.banda_id = c.id group by a.nombre order by cantidadbandas desc limit 1 ;
```
#### Ejercicio 27
Enunciado: El nombre de los álbumes cuyas bandas fueron al menos a un concierto en el país "Argentina", ordenados por ranking de mejor a peor.
Resolución query:

```sql
select a.nombre from albumes a where exists (select 1 from conciertos_musicos c join conciertos d on c.concierto_id = d.id where a.banda_id = c.banda_id and d.pais = 'Argentina') order by a.ranking desc;

```
#### Ejercicio 28
Enunciado: La cantidad de canciones que tiene cada banda, ordenadas de mayor a menor cantidad de canciones. Mostrar el nombre de la banda y la cantidad de canciones.
Resolución query:

```sql
select a.nombre as Bandas,count(b.id) as CantidadCanciones from bandas a join canciones b on b.banda_id = a.id group by a.nombre order by cantidadcanciones desc; 
```

### Nivel 4 (Uy, qué está pasando?)

#### Ejercicio 29
Enunciado: El primer álbum de todas las bandas. Mostrar el nombre de la banda, del álbum y el año de lanzamiento. ¿Y para hacerlo con el último de cada banda?
Resolución query:

```sql
Primera Query
select a.nombre as Bandas, min(b.lanzamiento) as PrimerAlbum from bandas a join albumes b on b.banda_id = a.id group by a.nombre;

Segunda Query
select a.nombre as Bandas, max(b.lanzamiento) as UltimoAlbum from bandas a join albumes b on b.banda_id = a.id group by a.nombre;
```
#### Ejercicio 30
Enunciado: La cantidad promedio de integrantes de las bandas por cada género musical. Mostrar el género y la cantidad promedio de integrantes.
Resolución query:

```sql
select a.genero as Genero ,avg(a.cant_integrantes) as CantidadPromedio from bandas a group by a.genero 
```
#### Ejercicio 31
Enunciado: El nombre de las bandas que participaron en todos los conciertos que ocurrieron en el país "Argentina".
Resolución query:

```sql
select a.nombre as BandasParticiparon from bandas a join conciertos_musicos b on b.banda_id = a.id join conciertos c on b.concierto_id = c.id where c.pais = 'Argentina';
```
#### Ejercicio 32
Enunciado: Las bandas cuyo promedio de duración de canciones es mayor a 5 minutos. Mostrar el nombre de la banda y el promedio de duración de sus canciones.
Resolución query:

```sql
select a.nombre, avg(b.duracion) from bandas a join canciones b on b.banda_id = a.id group by a.nombre having avg(b.duracion) > 5;
```
#### Ejercicio 33
Enunciado: El nombre de las bandas que no tienen conciertos registrados.
Resolución query:

```sql
select a.nombre from bandas a where not exists(select 1 from conciertos_musicos b join conciertos c on b.concierto_id = c.id where b.banda_id = a.id);
```
#### Ejercicio 34
Enunciado: El nombre y ranking de los álbumes que tienen todas sus canciones con un ranking peor o igual a 30.
Resolución query:

```sql
select a.nombre, a.ranking from albumes a join canciones b on b.album_id = a.id group by a.id , a.nombre ,a.ranking having max(b.ranking) <= 30;
```
#### Ejercicio 35
Enunciado: El nombre de las bandas que tienen a más de la mitad de sus canciones con un ranking peor o igual a 30. Mostrar también la cantidad de canciones rankeadas peor o igual a 30, así como el promedio de ranking de todas las canciones de la banda.
Resolución query:

```sql
select a.nombre, count(*) as TotalCanciones, sum(case when b.ranking <= 30 then 1 else 0 end) as CancionesPeorIguala30Ranking, avg(b.ranking) as Promedio from bandas a join canciones b on b.banda_id = a.id  group by a.id, a.nombre having sum(case when b.ranking <= 30 then 1 else 0 end) > count(*)/2;
```
#### Ejercicio 36
Enunciado: El nombre de las bandas que no tienen ninguna canción dentro del TOP 10 de canciones (según fulanito). Mostrar también el promedio de ranking de todas las canciones de la banda, y ranking mínimo de ellas (es decir, el de su mejor canción).

```sql
select a.nombre, avg(b.ranking) as PromedioRanking, min(b.ranking) as MejorRanking from bandas a join canciones b on b.banda_id = a.id group by a.id ,a.nombre having min(b.ranking) > 10;
```
#### Ejercicio 37
Enunciado: El nombre de las canciones cuyo ranking es mejor que el ranking del álbum al que pertenecen. Mostrar también el ranking de la canción, así como el nombre del álbum y su ranking. Ordenar por ranking de canción (de mejor a peor).

```sql
select a.nombre as Cancion, a.ranking as RankingCancion, b.nombre as Album , b.ranking as RankingAlbum from canciones a join albumes b on a.album_id = b.id where a.ranking < b.ranking order by a.ranking asc;
```
#### Ejercicio 38
Enunciado: Las bandas y los conciertos donde el concierto se realizó en el país de origen de la banda. Mostrar (en este orden) el nombre de la banda, el del concierto, y el país de origen de la banda.

```sql
select a.nombre, c.nombre from bandas a join conciertos_musicos b on b.banda_id = a.id join conciertos c on b.concierto_id = c.id where c.pais = a.pais_origen ;
```