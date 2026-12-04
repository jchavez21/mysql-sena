-- Reto DISTINCT: muestra solo Region,
-- de Asia y África
SELECT DISTINCT Region
FROM world.country
WHERE (Continent = 'Asia' OR Continent = 'Africa') AND Region LIKE '%ern%'
ORDER BY Region
LIMIT 3 OFFSET 1;