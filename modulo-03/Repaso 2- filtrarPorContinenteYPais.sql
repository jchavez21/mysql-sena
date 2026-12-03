-- Repaso 2 - filtrar por continente Asia y pais China usando alias
SELECT Name AS pais, Population / SurfaceArea AS densidad
FROM world.country
WHERE Continent = 'Asia' AND Name = 'China'
ORDER BY densidad DESC;