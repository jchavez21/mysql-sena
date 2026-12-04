-- ---------- (1) SCRIPT ----------

-- Selecciona la base de datos "biblioteca" para que las siguientes instrucciones se ejecuten en ella
USE biblioteca;

-- Borra la tabla "socios" si ya existe, para poder crearla de nuevo desde cero (se pierden sus datos)
DROP TABLE IF EXISTS socios;

-- Crea la tabla "socios" con sus columnas y restricciones
CREATE TABLE socios (
    -- Entero sin signo, obligatorio, se autoincrementa y es la llave primaria
    id_socio INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    -- Texto de hasta 20 caracteres, obligatorio
    documento VARCHAR(20) NOT NULL,
    -- Texto de hasta 100 caracteres, obligatorio
    nombre VARCHAR(100) NOT NULL,
    -- Texto de hasta 20 caracteres, opcional (MySQL lo guarda como DEFAULT NULL)
    celular VARCHAR(20),
    -- Texto de hasta 100 caracteres, acepta NULL (MySQL lo guarda como DEFAULT NULL)
    correo VARCHAR(100) NULL,
    -- Entero pequeño sin signo (0 a 255), acepta NULL
    estrato TINYINT UNSIGNED NULL,
    -- Fecha obligatoria; si no se envía, toma la fecha actual (MySQL lo guarda como DEFAULT (curdate()))
    fecha_afiliacion  DATE NOT NULL DEFAULT (CURRENT_DATE),
    -- MySQL lo convierte en tinyint(1): obligatorio y por defecto 1, pero acepta cualquier entero de -128 a 127
    activo BOOLEAN NOT NULL DEFAULT TRUE,
    -- Decimal de 8 dígitos con 2 decimales, obligatorio; si no se envía, vale 0.00
    multas_pendientes DECIMAL(8,2) NOT NULL DEFAULT 0,
    -- Impide que dos socios tengan el mismo documento
    CONSTRAINT uq_socios_documento UNIQUE (documento),
    -- Impide que dos socios tengan el mismo correo (varios NULL sí se permiten)
    CONSTRAINT uq_socios_correo UNIQUE (correo),
    -- Rechaza estratos fuera de 1 a 6; un NULL sí pasa
    CONSTRAINT chk_socios_estrato CHECK (estrato BETWEEN 1 AND 6),
    -- Rechaza multas fuera de 0 a 500000
    CONSTRAINT chk_socios_multas_pendientes CHECK (multas_pendientes BETWEEN 0 AND 500000)
);

-- Inserta a Carlos Peña con todos sus datos; las columnas omitidas toman su valor por defecto
INSERT INTO socios (documento, nombre, celular, correo, estrato)
VALUES ('1076111222', 'Carlos Peña', '3001112233', 'carlos.pena@correo.com', 3);

-- Inserta a Diana López sin celular (NULL)
INSERT INTO socios (documento, nombre, celular, correo, estrato)
VALUES ('52333444', 'Diana López', NULL, 'diana.lopez@correo.com', 2);

-- Inserta a Jorge Díaz sin correo ni estrato (NULL)
INSERT INTO socios (documento, nombre, celular, correo, estrato)
VALUES ('1020555666', 'Jorge Díaz', '3204445566', NULL, NULL);

-- Prueba: cambia activo a 5 en el socio con id_socio = 1 para comprobar que tinyint(1) acepta valores distintos de 0 y 1
UPDATE socios SET activo = 5 WHERE id_socio = 1;

-- Muestra el valor numérico real de activo, sin que el cliente lo convierta en true/false
SELECT id_socio, nombre, activo + 0 AS activo_real FROM socios;

-- Cambia a Activo (1) la columna activo del socio con id_socio = 1
UPDATE socios SET activo = TRUE WHERE id_socio = 1;

-- Muestra todas las columnas solo del socio con id_socio = 2
SELECT * FROM socios WHERE id_socio = 2;

-- Cambia a FALSE (0) la columna activo del socio con id_socio = 2
UPDATE socios SET activo = FALSE WHERE id_socio = 2;

-- Muestra todas las columnas del socio con id_socio = 3 (para verificar antes de borrar)
SELECT * FROM socios WHERE id_socio = 3;

-- Elimina la fila del socio con id_socio = 3
DELETE FROM socios WHERE id_socio = 3;

-- Muestra la sentencia CREATE TABLE tal como MySQL guardó la tabla, con todas sus restricciones
SHOW CREATE TABLE socios;

/* Resultado de SHOW CREATE TABLE:
CREATE TABLE `socios` (
  `id_socio` int unsigned NOT NULL AUTO_INCREMENT,
  `documento` varchar(20) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `celular` varchar(20) DEFAULT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `estrato` tinyint unsigned DEFAULT NULL,
  `fecha_afiliacion` date NOT NULL DEFAULT (curdate()),
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `multas_pendientes` decimal(8,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`id_socio`),
  UNIQUE KEY `uq_socios_documento` (`documento`),
  UNIQUE KEY `uq_socios_correo` (`correo`),
  CONSTRAINT `chk_socios_estrato` CHECK ((`estrato` between 1 and 6)),
  CONSTRAINT `chk_socios_multas_pendientes` CHECK ((`multas_pendientes` between 0 and 500000))
)
*/

-- ---------- (2) RESULTADO DEL DESCRIBE ----------

-- Muestra la estructura de la tabla: columnas, tipos, si aceptan NULL, llaves y valores por defecto
DESCRIBE socios;

-- ---------- (3) JUSTIFICACIÓN DE CADA RESTRICCIÓN ----------

-- id_socio: `id_socio` int unsigned NOT NULL AUTO_INCREMENT → porque identifica a cada socio con un número único que se genera solo y nunca es negativo
-- documento: `documento` varchar(20) NOT NULL → porque todo socio debe tener documento y se guarda como texto para conservar ceros iniciales y no hacer cálculos con él
-- nombre: `nombre` varchar(100) NOT NULL → porque no se puede registrar un socio sin saber quién es
-- celular: `celular` varchar(20) DEFAULT NULL → porque no todos los socios tienen o quieren dar celular, y es texto porque no se opera matemáticamente
-- correo: `correo` varchar(100) DEFAULT NULL → porque es un dato de contacto opcional y algunos socios no tienen correo
-- estrato: `estrato` tinyint unsigned DEFAULT NULL → porque es un número pequeño y positivo, y puede no conocerse al momento de la afiliación
-- fecha_afiliacion: `fecha_afiliacion` date NOT NULL DEFAULT (curdate()) → porque siempre debe saberse cuándo se afilió y, si no se indica, se asume el día del registro
-- activo: `activo` tinyint(1) NOT NULL DEFAULT '1' → porque garantiza que el campo nunca quede vacío y que un socio nuevo empiece en 1 (activo); no garantiza que solo haya 0 o 1, ya que tinyint acepta cualquier entero de -128 a 127 (por eso se pudo guardar un 5)
-- multas_pendientes: `multas_pendientes` decimal(8,2) NOT NULL DEFAULT '0.00' → porque es dinero y requiere valores exactos con decimales, y un socio nuevo no debe nada
-- PRIMARY KEY: PRIMARY KEY (`id_socio`) → porque garantiza que cada fila sea única y no nula, y permite identificar a un socio sin ambigüedad
-- uq_socios_documento: UNIQUE KEY `uq_socios_documento` (`documento`) → porque una misma persona no puede afiliarse dos veces con el mismo documento
-- uq_socios_correo: UNIQUE KEY `uq_socios_correo` (`correo`) → porque dos socios no deben compartir el mismo correo, aunque sí se permiten varios NULL
-- chk_socios_estrato: CONSTRAINT `chk_socios_estrato` CHECK ((`estrato` between 1 and 6)) → porque en Colombia los estratos socioeconómicos solo van del 1 al 6; si el estrato es NULL la condición da desconocido (no falso) y el CHECK solo rechaza lo falso, por eso Jorge pudo quedar sin estrato
-- chk_socios_multas_pendientes: CONSTRAINT `chk_socios_multas_pendientes` CHECK ((`multas_pendientes` between 0 and 500000)) → porque una multa no puede ser negativa y se fija un tope máximo de 500.000

-- ---------- (4) PRUEBAS DE REGLAS ----------

/* Cada consulta DEBE dar error. Para probarlas, quita la apertura y el cierre
   de este comentario y ejecútalas una por una.

-- Regla que rompe: el correo debe ser único
-- Error que predigo: Error (1062): Duplicate entry correo
INSERT INTO socios (documento, nombre, celular, correo, estrato)
VALUES ('1076111333', 'Carlos Peña', '3001112234', 'carlos.pena@correo.com', 3);

-- Regla que rompe: el estrato debe ser entre 1 y 6, 7 viola esa regla
-- Error que predigo: 3819 check constraint is violated
INSERT INTO socios (documento, nombre, celular, correo, estrato)
VALUES ('1076111555', 'Carlos Peña', '3001112235', 'c.pena@correo.com', 7);

-- Regla que rompe: la multa no debe ser superior a 500.000
-- Error que predigo: Error (3819): Check constraint
UPDATE socios
SET multas_pendientes = 600000
WHERE id_socio = 2;
*/
