SELECT name, continent
FROM world.country
WHERE Continent IN ('Oceania', 'Antarctica')
AND IndepYear IS NULL;

