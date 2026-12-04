-- Ejercicio 8 - Parte A: muestra los continentes, sin repetir, de la A a la Z
SELECT DISTINCT Continent
FROM world.country
ORDER BY CAST(Continent AS CHAR);

-- Ejercicio 8 - Parte B: muestra solo GovernmentForm, de los países de Suramérica. 
-- "Sin repetir" y "de la A a la Z"
SELECT DISTINCT GovernmentForm
FROM world.country
WHERE Continent = 'South America'
ORDER BY GovernmentForm;

-- Ejercicio 8 - Parte C: muestra Continent y Region, de todas las filas
SELECT DISTINCT Continent, Region
FROM world.country
ORDER BY CAST(continent AS CHAR), Region ASC;

-- Ejercicio 8 - Parte D: muestra solo IndepYear, los 5 más recientes, sin repetir
-- de los países de Europa con año de independencia registrado.
SELECT DISTINCT IndepYear
FROM world.country
WHERE Continent = 'Europe' AND IndepYear IS NOT NULL
ORDER BY IndepYear DESC
LIMIT 5;







