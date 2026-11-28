-- Reto de la sesión 3. encontrar el país de Suramérica con la segunda mayor densidad de población
SELECT Name, Population/ SurfaceArea AS densidad
FROM world.country
WHERE Continent = 'South America'
ORDER BY densidad DESC
LIMIT 1 OFFSET 1;