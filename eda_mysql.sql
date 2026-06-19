USE motogp_2025;

-- =====================================================
-- CONSULTA 1
-- Insight: Identifica los pilotos con más puntos del campeonato.
-- =====================================================
SELECT piloto, puntos_totales
FROM clasificacion_pilotos
ORDER BY puntos_totales DESC
LIMIT 10;

-- =====================================================
-- CONSULTA 2
-- Insight: Ranking de equipos por puntos ascendentemente.
-- =====================================================
SELECT equipo, puntos_totales
FROM clasificacion_equipos
ORDER BY puntos_totales ASC;

-- =====================================================
-- CONSULTA 3
-- Insight: Número de victorias por piloto.
-- =====================================================
SELECT ganador AS piloto, COUNT(*) AS victorias
FROM resultados_gp
GROUP BY ganador
ORDER BY victorias DESC;

-- =====================================================
-- CONSULTA 4
-- Insight: Comparativa entre equipos Factory e Independientes.
-- =====================================================
SELECT tipo_equipo,
	COUNT(*) AS equipos,
	SUM(puntos_totales) AS puntos_totales,
	AVG(puntos_totales) AS media_puntos
FROM clasificacion_equipos
GROUP BY tipo_equipo;

-- =====================================================
-- CONSULTA 5
-- Insight: Pilotos por encima de la media del campeonato.
-- =====================================================
SELECT piloto, puntos_totales
FROM clasificacion_pilotos
WHERE puntos_totales >
(
    SELECT AVG(puntos_totales)
    FROM clasificacion_pilotos
)
ORDER BY puntos_totales DESC;

-- =====================================================
-- CONSULTA 6
-- Insight: Identifica los equipos que están por encima de la media de los puntos.
-- =====================================================
WITH equipos_top AS
(
    SELECT
        equipo,
        puntos_totales
    FROM clasificacion_equipos
),
media_campeonato AS
(
    SELECT AVG(puntos_totales) media_puntos
    FROM equipos_top
)
SELECT *
FROM equipos_top
WHERE puntos_totales >
(
	SELECT media_puntos
    FROM media_campeonato
);

-- =====================================================
-- CONSULTA 7
-- Insight: Segmentación para análisis competitivo de los pilotos.
-- =====================================================
SELECT
    piloto,
    puntos_totales,
    CASE
        WHEN puntos_totales >= 300 THEN 'Candidato al título'
        WHEN puntos_totales >= 100 THEN 'Competitivo'
        ELSE 'Secundario'
    END AS estado
FROM clasificacion_pilotos;

-- =====================================================
-- CONSULTA 8
-- Insight: Crea, actualiza y elimina un piloto de pruebas inventado.
-- =====================================================
-- INSERT
INSERT INTO pilotos_pruebas (constructor, numero, piloto)
VALUES ('Yamaha', 99, 'Piloto Demo');
SELECT * FROM pilotos_pruebas WHERE numero = 99;
-- UPDATE
UPDATE pilotos_pruebas
SET piloto = 'Piloto Demo Actualizado'
WHERE numero = 99;
SELECT * FROM pilotos_pruebas WHERE numero = 99;
-- DELETE
DELETE FROM pilotos_pruebas
WHERE numero = 99;
SELECT * FROM pilotos_pruebas WHERE numero = 99;

-- =====================================================
-- CONSULTA 9
-- Insight: Convertir los puntos totales de cada piloto a DECIMAL.
-- =====================================================
SELECT
    piloto,
    CAST(puntos_totales AS DECIMAL(10,2)) AS puntos_decimal
FROM clasificacion_pilotos;

-- =====================================================
-- CONSULTA 10
-- Insight: Cambiar formato de la fecha de inicio del calendario de Año-Mes-Día a Día-Mes-Año.
-- =====================================================
SELECT
    ronda,
    fecha_inicio,
    DATE_FORMAT(
        fecha_inicio,
        '%d/%m/%Y'
    ) AS fecha_convertida
FROM calendario;

-- =====================================================
-- CONSULTA 11
-- Insight: Ranking de los pilotos.
-- =====================================================
SELECT
    piloto,
    puntos_totales,
    DENSE_RANK() OVER(
        ORDER BY puntos_totales DESC
    ) AS ranking
FROM clasificacion_pilotos;

-- =====================================================
-- CONSULTA 12
-- Insight: Averiguar a qué tipo de equipo pertenece cada piloto.
-- =====================================================
SELECT
    pp.piloto,
    pp.equipo,
    ce.tipo_equipo
FROM pilotos_participantes pp
LEFT JOIN clasificacion_equipos ce
ON pp.equipo = ce.equipo;

-- =====================================================
-- CONSULTA 13
-- Insight: Determina qué constructor transforma mejor sus recuros por vitorias.
-- =====================================================
SELECT
    pp.constructor,
    COUNT(*) AS victorias
FROM resultados_gp rg
INNER JOIN pilotos_participantes pp
    ON rg.ganador = pp.piloto
GROUP BY pp.constructor
ORDER BY victorias DESC;
