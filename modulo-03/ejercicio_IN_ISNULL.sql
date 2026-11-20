-- EJERCICIO IN e IS NULL
-- Países de Oceanía o de la Antártida que no tienen año de independencia registrado.
SELECT Name, Continent
FROM world.country
WHERE Continent IN ('Oceania', 'Antarctica')
  AND IndepYear IS NULL;
