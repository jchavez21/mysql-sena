-- Ejercicio 6 - Parte A: Filtro de los países cuyo nombre empieza con "Co".
SELECT Name, Continent
FROM world.country
WHERE Name LIKE 'Co%';

-- Ejercicio 6 - Parte B: Filtro de los países de las regiones 'Central America' o 'Caribbean' 
-- que tengan entre 1 y 10 millones de habitantes
SELECT Name, Region, Population
FROM world.country
WHERE Region IN ('Central America', 'Caribbean')
AND Population BETWEEN 1000000 AND 10000000;

-- Ejercicio 6 - Parte C: filtro de los paises de europa que no tienen año de independencia
SELECT Name, indepYear
FROM world.country
WHERE Continent IN ('Europe')
AND indepYear IS NULL;

-- Ejercicio 6 - Parte D: filtra y deja los países cuyo nombre termina en "land" y 
-- quita los que terminan en "Island", que no están en Europa.
SELECT Name, Continent
FROM world.country
WHERE Name LIKE '%land'
AND Continent NOT IN ('Europe')
AND Name NOT LIKE '%Island'; 









