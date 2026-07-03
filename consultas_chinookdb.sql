-- Primer ronda de consultas 10 ejercicios
/*
EJERCICIO 1
Selecciona el nombre (FirstName), apellido (LastName) y correo electrónico (Email) 
de todos los clientes (customers) que vivan en el país (Country) 'Brazil'.
*/
SELECT FirstName AS nombre, LastName AS apellido, Email AS correo_electronico
FROM customers
WHERE Country = 'Brazil';

/*
EJERCICIO 2
Obtén los títulos de los primeros 10 álbumes (albums) ordenados alfabéticamente de la A a la Z.
*/
SELECT Title AS titulo
FROM albums
ORDER BY titulo ASC
LIMIT 10;

/*
EJERCICIO 3
¿Cuántas canciones (tracks) pertenecen a cada género musical? Muestra el GenreId y 
la cantidad total de canciones de ese género, agrupado por GenreId.
*/
SELECT g.GenreId, g.Name, COUNT(*) AS Total
FROM genres g
INNER JOIN tracks t ON g.GenreId = t.GenreId
GROUP BY t.GenreId
ORDER BY Total DESC;

-- Creamos esta vista para verificar el total de registros coincida con los valores divididos en total de generos
CREATE VIEW total_genero_musical AS
SELECT g.GenreId, g.Name, COUNT(*) AS Total
FROM genres g
INNER JOIN tracks t ON g.GenreId = t.GenreId
GROUP BY t.GenreId
ORDER BY Total DESC;

SELECT SUM(Total)
FROM total_genero_musical; -- 3503

SELECT COUNT(*) FROM tracks; -- 3503

/*
EJERCICIO 4
Muestra una lista con el nombre de cada canción (tracks.Name) y el título del álbum al que pertenece (albums.Title).
*/
SELECT t.Name AS nombre_cancion, a.Title AS titulo_ambum
FROM tracks t
INNER JOIN albums a ON t.AlbumId = a.AlbumId;

/*
EJERCICIO 5
Encuentra el nombre de la canción (tracks.Name), el título del álbum (albums.Title) 
y el nombre del artista (artists.Name). Pista: Necesitarás unir tres tablas.
*/
SELECT t.Name AS nombre_cancion, a.Title AS titulo_ambum, ar.Name AS nombre_artista
FROM tracks t
INNER JOIN albums a ON t.AlbumId = a.AlbumId
INNER JOIN artists ar ON a.ArtistId = ar.ArtistId;

/*
EJERCICIO 6
Calcula el total facturado por cada cliente en la tabla invoices. Muestra el CustomerId y la 
suma de su columna Total (asumiendo que está dentro de las columnas ocultas de invoices). 
Filtra los resultados para mostrar solo a los clientes que hayan gastado más de $40 en total.
*/
SELECT i.CustomerId AS customer_id, c.FirstName || ' ' || c.LastName AS full_name, SUM(i.Total) AS total_money
FROM invoices i
INNER JOIN customers c ON i.CustomerId = c.CustomerId
GROUP BY i.CustomerId
HAVING SUM(i.Total) > 40
ORDER BY SUM(i.Total) ASC;

/*
EJERCICIO 7
Lista los nombres de todas las canciones (tracks.Name) que forman parte de la playlist 
llamada 'Grunge' (buscando por el nombre en la tabla playlists). Recuerda usar la tabla intermedia playlist_track.
*/
SELECT t.Name AS song_name
FROM tracks t
INNER JOIN playlist_track pt ON t.TrackId = pt.TrackId
INNER JOIN playlists p ON pt.PlaylistId = p.PlaylistId
WHERE p.Name = 'Grunge'; -- 15 canciones regresan

SELECT COUNT(*) FROM playlist_track WHERE PlaylistId = 16; -- 15 canciones en total

/*
EJERCICIO 8
La tabla employees tiene una columna llamada ReportsTo que hace referencia al EmployeeId de su jefe. 
Escribe una consulta que muestre el nombre del empleado (FirstName) junto con el nombre de su jefe inmediato.
*/
SELECT 
  e2.FirstName || ' ' || e2.LastName AS employee_full_name,
  COALESCE(e1.FirstName || ' ' || e1.LastName, 'No reporta a alguien') AS reports_to_full_name
FROM employees e1
INNER JOIN employees e2 ON e1.EmployeeId = e2.ReportsTo;

/*
EJERCICIO 9
Encuentra los nombres de las canciones (tracks.Name) que tienen una duración (Milliseconds) 
estrictamente mayor que la duración promedio de todas las canciones de la base de datos.
*/
SELECT Name, Milliseconds
FROM tracks
WHERE Milliseconds > (SELECT AVG(Milliseconds) FROM tracks);

/*
EJERCICIO 10
¿Cuál es el artista que más canciones tiene registradas? Muestra el nombre del artista (artists.Name) 
y el conteo total de sus canciones (tracks). Ordena el resultado de mayor a menor y muestra únicamente el primer registro.
*/
SELECT a.Name AS artist_name, COUNT(*) AS total_songs
FROM artists a
INNER JOIN albums al ON a.ArtistId = al.ArtistId
INNER JOIN tracks t ON al.AlbumId = t.AlbumId
GROUP BY a.ArtistId
ORDER BY total_songs DESC
LIMIT 1;
