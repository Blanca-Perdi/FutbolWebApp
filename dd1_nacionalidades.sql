-- Selección de la base de datos
USE futbol;

SET NAMES utf8mb4;

START TRANSACTION;

-- Creación del grupo de nacionalidades
INSERT INTO codetype (`Type`, `Description`, `Comment`)
VALUES ('NACION', 'Nacionalidades', '')
ON DUPLICATE KEY UPDATE `Type` = 'NACION';

-- Incorporación de las nacionalidades de jugadores y entrenadores
INSERT INTO codemast (`Type`, `Code`, `Description`)
SELECT
    'NACION',
    UPPER(LEFT(n.nombre, 3)),
    n.nombre
FROM (
    SELECT TRIM(Nacionalidad) AS nombre
    FROM jugador

    UNION

    SELECT TRIM(Nacionalidad)
    FROM entrenador
) AS n
LEFT JOIN codemast AS c
    ON c.`Type` = 'NACION'
    AND c.`Description` = n.nombre
WHERE n.nombre <> ''
    AND c.`Type` IS NULL;

-- Confirmación de los cambios
COMMIT;