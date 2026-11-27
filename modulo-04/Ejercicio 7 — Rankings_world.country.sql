-- Ejercicio 7 - Parte A: Los 5 países más poblados de Suramérica de mayor a menor
SELECT Name, Population
FROM world.country
WHERE Continent = 'South America'
ORDER BY population DESC
LIMIT 5;

-- Ejercicio 7 - Parte B: Los 3 países con menor superficie de todo el mundo, 
-- contando solo los que tienen año de independencia registrado
SELECT Name, SurfaceArea, IndepYear
FROM world.country
WHERE IndepYear IS NOT NULL
ORDER BY SurfaceArea
LIMIT 3;

-- Ejercicio 7 - Parte C: Los países de Europa ordenados por esperanza de vida, de mayor a menor
-- mostrando la página 2 con 10 países por página
SELECT Name, LifeExpectancy
FROM world.country
WHERE Continent = 'Europe'
ORDER BY LifeExpectancy DESC, Name ASC
LIMIT 10 OFFSET 10;

-- Ejercicio 7 - Parte D: 5 países de Asia con menor esperanza de vida, 
-- sin contar los que no tienen ese dato registrado
SELECT Name, LifeExpectancy
FROM world.country
WHERE Continent = 'Asia' AND LifeExpectancy IS NOT NULL
ORDER BY LifeExpectancy ASC
LIMIT 5;









