-- ============================================================
--  BASE DE DATOS: MotoGP Temporada 2025
--  Generado para MySQL Workbench
--  Valores nulos marcados como 'NPP' (No Participó/No Disponible) en los CSV.
-- ============================================================
-- Descomentar para eliminar la BBDD y crearla de nuevo.
-- DROP DATABASE IF EXISTS motogp_2025;
CREATE DATABASE IF NOT EXISTS motogp_2025
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE motogp_2025;

-- ============================================================
-- TABLA 1: CALENDARIO
-- Fuente: 01_calendario.csv
-- ============================================================
CREATE TABLE IF NOT EXISTS calendario (
    ronda TINYINT UNSIGNED NOT NULL,
    gran_premio VARCHAR(120) NOT NULL,
    circuito VARCHAR(120) NOT NULL,
    ciudad VARCHAR(100) NULL COMMENT 'NPP si no disponible.',
    fecha_inicio VARCHAR(30) NOT NULL COMMENT 'p.ej. "2 de marzo".',
    fecha_fin VARCHAR(30) NOT NULL COMMENT 'p.ej. "2 de marzo".',
    PRIMARY KEY (ronda)
)  ENGINE=INNODB COMMENT='Calendario de las 22 rondas de MotoGP 2025.';

-- ============================================================
-- TABLA 2: PILOTOS PARTICIPANTES
-- Fuente: 02_pilotos_participantes.csv
-- ============================================================
CREATE TABLE IF NOT EXISTS pilotos_participantes (
    id SMALLINT UNSIGNED NOT NULL AUTO_INCREMENT,
    tipo_equipo VARCHAR(100) NOT NULL,
    equipo VARCHAR(80) NOT NULL,
    constructor VARCHAR(20) NOT NULL,
    moto VARCHAR(60) NOT NULL,
    numero TINYINT UNSIGNED NOT NULL,
    piloto VARCHAR(80) NOT NULL,
    rondas VARCHAR(60) NOT NULL COMMENT '"Todas" o lista de rondas; NPP si no consta.',
    PRIMARY KEY (id),
    KEY idx_numero (numero) COMMENT 'Índice útil acelerar búsquedas frecuentes por numero.',
    KEY idx_constructor (constructor) COMMENT 'Índice útil acelerar búsquedas frecuentes por constructor.'
)  ENGINE=INNODB COMMENT='Pilotos inscritos en MotoGP 2025.';

-- ============================================================
-- TABLA 3: PILOTOS DE PRUEBAS
-- Fuente: 03_pilotos_pruebas.csv
-- ============================================================
CREATE TABLE IF NOT EXISTS pilotos_pruebas (
    id TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
    constructor VARCHAR(20) NOT NULL,
    numero TINYINT UNSIGNED NULL COMMENT 'NPP si no lleva número asignado.',
    piloto VARCHAR(80) NOT NULL,
    PRIMARY KEY (id),
    KEY idx_numero (numero) COMMENT 'Índice útil acelerar búsquedas frecuentes por numero.',
    KEY idx_constructor (constructor) COMMENT 'Índice útil acelerar búsquedas frecuentes por constructor.'
)  ENGINE=INNODB COMMENT='Pilotos de pruebas (development riders) MotoGP 2025.';

-- ============================================================
-- TABLA 4: RESULTADOS POR GRAN PREMIO
-- Fuente: 04_resultados_gp.csv
-- ============================================================
CREATE TABLE IF NOT EXISTS resultados_gp (
    ronda TINYINT UNSIGNED NOT NULL,
    gran_premio VARCHAR(120) NOT NULL,
    fp1 VARCHAR(80) NULL COMMENT 'Piloto con el mejor tiempo FP1; NPP si no disponible.',
    pr VARCHAR(80) NULL COMMENT 'Piloto con el mejor tiempo PR (Practice).',
    fp2 VARCHAR(80) NULL COMMENT 'Piloto con el mejor tiempo FP2.',
    q1_piloto1 VARCHAR(80) NULL COMMENT 'Piloto clasificado Q1 (1er eliminado).',
    q1_piloto2 VARCHAR(80) NULL COMMENT 'Piloto clasificado Q1 (2o eliminado).',
    pole_position VARCHAR(80) NULL COMMENT 'Piloto en pole.',
    pole_tiempo TIME(3) NULL COMMENT 'Tiempo de pole (mm:ss.mmm).',
    sprint_race VARCHAR(80) NULL COMMENT 'Ganador carrera sprint.',
    warm_up VARCHAR(80) NULL COMMENT 'Mejor tiempo warm-up.',
    ganador VARCHAR(80) NULL COMMENT 'Ganador de la carrera.',
    puesto2 VARCHAR(80) NULL COMMENT '2.o clasificado.',
    puesto3 VARCHAR(80) NULL COMMENT '3.er clasificado.',
    vuelta_rapida VARCHAR(80) NULL COMMENT 'Piloto vuelta rápida.',
    vuelta_tiempo TIME(3) NULL COMMENT 'Tiempo vuelta rápida (mm:ss.mmm).',
    PRIMARY KEY (ronda),
    INDEX idx_resultados_ganador (ganador) COMMENT 'Índice útil acelerar búsquedas frecuentes por ganador.'
)  ENGINE=INNODB COMMENT='Resultados resumidos de cada Gran Premio 2025.';

-- ============================================================
-- SISTEMA DE PUNTUACIÓN DESDE 2023
-- Posición			1º	2º	3º	4º	5º	6º	7º	8º	9º	10º	11º	12º	13º	14º	15º
-- Carrera Race		25	20	16	13	11	10	9	8	7	6	5	4	3	2	1
-- Carrera Sprint	12	9	7	6	5	4	3	2	1
-- ============================================================

-- ============================================================
-- TABLA 5: CLASIFICACIÓN DE PILOTOS
-- Fuente: 05_clasificacion_pilotos.csv
-- Columnas S/R por cada GP = Sprint / Race
-- ============================================================
CREATE TABLE IF NOT EXISTS clasificacion_pilotos (
    pos TINYINT UNSIGNED NOT NULL,
    piloto VARCHAR(80) NOT NULL,
    moto VARCHAR(20) NOT NULL,
    equipo VARCHAR(80) NOT NULL	COMMENT 'Se escoge el equipo que se haya dentro de la tabla clasificacion_equipos, debido a que forma parte de este equipo o conjunto de equipos.',
    -- Tailandia
    THA_S VARCHAR(6) NULL,
    THA_R VARCHAR(6) NULL,
    -- Argentina
    ARG_S VARCHAR(6) NULL,
    ARG_R VARCHAR(6) NULL,
    -- Américas
    AME_S VARCHAR(6) NULL,
    AME_R VARCHAR(6) NULL,
    -- Catar
    QAT_S VARCHAR(6) NULL,
    QAT_R VARCHAR(6) NULL,
    -- España. Jerez de la Frontera
    SPA_S VARCHAR(6) NULL,
    SPA_R VARCHAR(6) NULL,
    -- Francia
    FRA_S VARCHAR(6) NULL,
    FRA_R VARCHAR(6) NULL,
    -- Gran Bretaña
    GBR_S VARCHAR(6) NULL,
    GBR_R VARCHAR(6) NULL,
    -- Aragón. España
    ARA_S VARCHAR(6) NULL,
    ARA_R VARCHAR(6) NULL,
    -- Italia
    ITA_S VARCHAR(6) NULL,
    ITA_R VARCHAR(6) NULL,
    -- Países Bajos
    NED_S VARCHAR(6) NULL,
    NED_R VARCHAR(6) NULL,
    -- Alemania
    GER_S VARCHAR(6) NULL,
    GER_R VARCHAR(6) NULL,
    -- Rep. Checa
    CZE_S VARCHAR(6) NULL,
    CZE_R VARCHAR(6) NULL,
    -- Austria
    AUT_S VARCHAR(6) NULL,
    AUT_R VARCHAR(6) NULL,
    -- Hungría
    HUN_S VARCHAR(6) NULL,
    HUN_R VARCHAR(6) NULL,
    -- Cataluña. España
    CAT_S VARCHAR(6) NULL,
    CAT_R VARCHAR(6) NULL,
    -- San Marino
    RSM_S VARCHAR(6) NULL,
    RSM_R VARCHAR(6) NULL,
    -- Japón
    JPN_S VARCHAR(6) NULL,
    JPN_R VARCHAR(6) NULL,
    -- Indonesia
    INA_S VARCHAR(6) NULL,
    INA_R VARCHAR(6) NULL,
    -- Australia
    AUS_S VARCHAR(6) NULL,
    AUS_R VARCHAR(6) NULL,
    -- Malasia
    MAL_S VARCHAR(6) NULL,
    MAL_R VARCHAR(6) NULL,
    -- Portugal
    POR_S VARCHAR(6) NULL,
    POR_R VARCHAR(6) NULL,
    -- Valencia. España
    VAL_S VARCHAR(6) NULL,
    VAL_R VARCHAR(6) NULL,
    puntos_totales SMALLINT UNSIGNED NULL,
    PRIMARY KEY (pos),
    KEY idx_piloto_cls (piloto) COMMENT 'Índice útil acelerar búsquedas frecuentes por piloto.'
) ENGINE=InnoDB
  COMMENT='Clasificación mundial de pilotos MotoGP 2025. S=Sprint, R=Race. Valores: posición numérica, Ret=retirado, DNS=no salida, DNF=no terminó, WD=wildcard, INJ=lesión/baja, DSQ=descalificado, NPP=no participó.';

-- ============================================================
-- TABLA 6: BMW M AWARD
-- Fuente: 06_bmw_m_award.csv
-- (Puntuación por posición en vuelta más rápida en carrera)
-- ============================================================
CREATE TABLE IF NOT EXISTS bmw_m_award (
    pos TINYINT UNSIGNED NOT NULL,
    numero TINYINT UNSIGNED NOT NULL,
    piloto VARCHAR(80) NOT NULL,
    moto VARCHAR(20) NOT NULL,
    -- Tailandia
    THA VARCHAR(6) NULL,
    -- Argentina
    ARG VARCHAR(6) NULL,
    -- Américas
    AME VARCHAR(6) NULL,
    -- Catar
    QAT VARCHAR(6) NULL,
    -- España. Jerez de la Frontera
    SPA VARCHAR(6) NULL,
    -- Francia
    FRA VARCHAR(6) NULL,
    -- Gran Bretaña
    GBR VARCHAR(6) NULL,
    -- Aragón. España
    ARA VARCHAR(6) NULL,
    -- Italia
    ITA VARCHAR(6) NULL,
    -- Países Bajos
    NED VARCHAR(6) NULL,
    -- Alemania
    GER VARCHAR(6) NULL,
    -- Rep. Checa
    CZE VARCHAR(6) NULL,
    -- Austria
    AUT VARCHAR(6) NULL,
    -- Hungría
    HUN VARCHAR(6) NULL,
    -- Cataluña. España
    CAT VARCHAR(6) NULL,
    -- San Marino
    RSM VARCHAR(6) NULL,
    -- Japón
    JPN VARCHAR(6) NULL,
    -- Indonesia
    INA VARCHAR(6) NULL,
    -- Australia
    AUS VARCHAR(6) NULL,
    -- Malasia
    MAL VARCHAR(6) NULL,
    -- Portugal
    POR VARCHAR(6) NULL,
    -- Valencia. España
    VAL VARCHAR(6) NULL,
    puntos_totales SMALLINT UNSIGNED NULL,
    PRIMARY KEY (pos),
    KEY idx_piloto_bmw (piloto) COMMENT 'Índice útil acelerar búsquedas frecuentes por piloto.'
)  ENGINE=INNODB COMMENT='BMW M Award 2025 – puntuación por vuelta rápida en carrera.';

-- ============================================================
-- TABLA 7: CLASIFICACIÓN DE CONSTRUCTORES
-- Fuente: 07_clasificacion_constructores.csv
-- ============================================================
CREATE TABLE IF NOT EXISTS clasificacion_constructores (
    pos TINYINT UNSIGNED NOT NULL,
    constructor VARCHAR(20) NOT NULL,
    -- Tailandia
    THA_S VARCHAR(6) NULL,
    THA_R VARCHAR(6) NULL,
    -- Argentina
    ARG_S VARCHAR(6) NULL,
    ARG_R VARCHAR(6) NULL,
    -- Américas
    AME_S VARCHAR(6) NULL,
    AME_R VARCHAR(6) NULL,
    -- Catar
    QAT_S VARCHAR(6) NULL,
    QAT_R VARCHAR(6) NULL,
    -- España. Jerez de la Frontera
    SPA_S VARCHAR(6) NULL,
    SPA_R VARCHAR(6) NULL,
    -- Francia
    FRA_S VARCHAR(6) NULL,
    FRA_R VARCHAR(6) NULL,
    -- Gran Bretaña
    GBR_S VARCHAR(6) NULL,
    GBR_R VARCHAR(6) NULL,
    -- Aragón. España
    ARA_S VARCHAR(6) NULL,
    ARA_R VARCHAR(6) NULL,
    -- Italia
    ITA_S VARCHAR(6) NULL,
    ITA_R VARCHAR(6) NULL,
    -- Países Bajos
    NED_S VARCHAR(6) NULL,
    NED_R VARCHAR(6) NULL,
    -- Alemania
    GER_S VARCHAR(6) NULL,
    GER_R VARCHAR(6) NULL,
    -- Rep. Checa
    CZE_S VARCHAR(6) NULL,
    CZE_R VARCHAR(6) NULL,
    -- Austria
    AUT_S VARCHAR(6) NULL,
    AUT_R VARCHAR(6) NULL,
    -- Hungría
    HUN_S VARCHAR(6) NULL,
    HUN_R VARCHAR(6) NULL,
    -- Cataluña. España
    CAT_S VARCHAR(6) NULL,
    CAT_R VARCHAR(6) NULL,
    -- San Marino
    RSM_S VARCHAR(6) NULL,
    RSM_R VARCHAR(6) NULL,
    -- Japón
    JPN_S VARCHAR(6) NULL,
    JPN_R VARCHAR(6) NULL,
    -- Indonesia
    INA_S VARCHAR(6) NULL,
    INA_R VARCHAR(6) NULL,
    -- Australia
    AUS_S VARCHAR(6) NULL,
    AUS_R VARCHAR(6) NULL,
    -- Malasia
    MAL_S VARCHAR(6) NULL,
    MAL_R VARCHAR(6) NULL,
    -- Portugal
    POR_S VARCHAR(6) NULL,
    POR_R VARCHAR(6) NULL,
    -- Valencia. España
    VAL_S VARCHAR(6) NULL,
    VAL_R VARCHAR(6) NULL,
    puntos_totales SMALLINT UNSIGNED NULL,
    PRIMARY KEY (pos),
    KEY idx_constructor_cls (constructor) COMMENT 'Índice útil acelerar búsquedas frecuentes por constructor.'
) ENGINE=InnoDB COMMENT='Campeonato de constructores MotoGP 2025. Cada celda GP muestra las dos mejores posiciones del constructor.';

-- ============================================================
-- TABLA 8: CLASIFICACIÓN DE EQUIPOS
-- Fuente: 08_clasificacion_equipos.csv
-- ============================================================
CREATE TABLE IF NOT EXISTS clasificacion_equipos (
    pos TINYINT UNSIGNED NOT NULL,
    equipo VARCHAR(80) NOT NULL,
    tipo_equipo ENUM('Fábrica', 'Independiente') NOT NULL,
    puntos_totales SMALLINT UNSIGNED NOT NULL,
    PRIMARY KEY (pos),
    KEY idx_equipo_cls (equipo) COMMENT 'Índice útil acelerar búsquedas frecuentes por equipo.'
)  ENGINE=INNODB COMMENT='Clasificación final del campeonato de equipos MotoGP 2025.';


-- ============================================================
-- CARGA DE DATOS (LOAD DATA LOCAL INFILE)
-- Ajusta la ruta a donde hayas guardado los CSV.
-- Ejecuta en MySQL Workbench con LOCAL INFILE habilitado.
-- Comprobación de que los datos a cargar contengan información y no estén vacíos.
-- Datos cargados en orden de creación de las Tablas correspondientes.
-- ============================================================
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/01_calendario.csv'
  INTO TABLE calendario
  CHARACTER SET utf8mb4
  FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
  LINES TERMINATED BY '\r\n'
  IGNORE 1 LINES
  (@ronda,@gran_premio,@circuito,@ciudad,@fecha_inicio,@fecha_fin)
  SET
  ronda = IF(@ronda='', NULL, @ronda),
  gran_premio = IF(@gran_premio='', NULL, @gran_premio),
  circuito = IF(@circuito='', NULL, @circuito),
  ciudad = IF(@ciudad='', NULL, @ciudad),
  fecha_inicio = IF(@fecha_inicio='', NULL, @fecha_inicio),
  fecha_fin = IF(@fecha_fin='', NULL, @fecha_fin);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/02_pilotos_participantes.csv'
  INTO TABLE pilotos_participantes
  CHARACTER SET utf8mb4
  FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
  LINES TERMINATED BY '\r\n'
  IGNORE 1 LINES
  (@tipo_equipo,@equipo,@constructor,@moto,@numero,@piloto,@rondas)
  SET
  tipo_equipo = IF(@tipo_equipo='', NULL, @tipo_equipo),
  equipo = IF(@equipo='', NULL, @equipo),
  constructor = IF(@constructor='', NULL, @constructor),
  moto = IF(@moto='', NULL, @moto),
  numero = IF(@numero='', NULL, @numero),
  piloto = IF(@piloto='', NULL, @piloto),
  rondas = IF(@rondas='', NULL, @rondas);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/03_pilotos_pruebas.csv'
  INTO TABLE pilotos_pruebas
  CHARACTER SET utf8mb4
  FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
  LINES TERMINATED BY '\r\n'
  IGNORE 1 LINES
  (@constructor,@numero,@piloto)
  SET
  constructor = IF(@constructor='', NULL, @constructor),
  numero = IF(@numero='', NULL, @numero),
  piloto = IF(@piloto='', NULL, @piloto);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/04_resultados_gp.csv'
  INTO TABLE resultados_gp
  CHARACTER SET utf8mb4
  FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
  LINES TERMINATED BY '\r\n'
  IGNORE 1 LINES
  (@ronda,@gran_premio,@fp1,@pr,@fp2,@q1_piloto1,@q1_piloto2,@pole_position,@pole_tiempo,@sprint_race,@warm_up,@ganador,@puesto2,@puesto3,@vuelta_rapida,@vuelta_tiempo)
  SET
  ronda = IF(@ronda='', NULL, @ronda),
  gran_premio = IF(@gran_premio='', NULL, @gran_premio),
  fp1 = IF(@fp1='', NULL, @fp1),
  pr = IF(@pr='', NULL, @pr),
  fp2 = IF(@fp2='', NULL, @fp2),
  q1_piloto1 = IF(@q1_piloto1='', NULL, @q1_piloto1),
  q1_piloto2 = IF(@q1_piloto2='', NULL, @q1_piloto2),
  pole_position = IF(@pole_position='', NULL, @pole_position),
  pole_tiempo = IF(@pole_tiempo='', NULL, @pole_tiempo),
  sprint_race = IF(@sprint_race='', NULL, @sprint_race),
  warm_up = IF(@warm_up='', NULL, @warm_up),
  ganador = IF(@ganador='', NULL, @ganador),
  puesto2 = IF(@puesto2='', NULL, @puesto2),
  puesto3 = IF(@puesto3='', NULL, @puesto3),
  vuelta_rapida = IF(@vuelta_rapida='', NULL, @vuelta_rapida),
  vuelta_tiempo = IF(@vuelta_tiempo='', NULL, @vuelta_tiempo);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/05_clasificacion_pilotos.csv'
  INTO TABLE clasificacion_pilotos
  CHARACTER SET utf8mb4
  FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
  LINES TERMINATED BY '\r\n'
  IGNORE 1 LINES
  (@pos,@piloto,@moto,@equipo,@THA_S,@THA_R,@ARG_S,@ARG_R,@AME_S,@AME_R,@QAT_S,@QAT_R,@SPA_S,@SPA_R,@FRA_S,@FRA_R,@GBR_S,@GBR_R,@ARA_S,@ARA_R,@ITA_S,@ITA_R,@NED_S,@NED_R,@GER_S,@GER_R,@CZE_S,@CZE_R,@AUT_S,@AUT_R,@HUN_S,@HUN_R,@CAT_S,@CAT_R,@RSM_S,@RSM_R,@JPN_S,@JPN_R,@INA_S,@INA_R,@AUS_S,@AUS_R,@MAL_S,@MAL_R,@POR_S,@POR_R,@VAL_S,@VAL_R,@puntos_totales)
  SET 
  pos = IF(@pos='', NULL, @pos),
  piloto = IF(@piloto='', NULL, @piloto),
  moto = IF(@moto='', NULL, @moto),
  equipo = IF(@equipo='', NULL, @equipo),
  THA_S = IF(@THA_S='', NULL, @THA_S),
  THA_R = IF(@THA_R='', NULL, @THA_R),
  ARG_S = IF(@ARG_S='', NULL, @ARG_S),
  ARG_R = IF(@ARG_R='', NULL, @ARG_R),
  AME_S = IF(@AME_S='', NULL, @AME_S),
  AME_R = IF(@AME_R='', NULL, @AME_R),
  QAT_S = IF(@QAT_S='', NULL, @QAT_S),
  QAT_R = IF(@QAT_R='', NULL, @QAT_R),
  SPA_S = IF(@SPA_S='', NULL, @SPA_S),
  SPA_R = IF(@SPA_R='', NULL, @SPA_R),
  FRA_S = IF(@FRA_S='', NULL, @FRA_S),
  FRA_R = IF(@FRA_R='', NULL, @FRA_R),
  GBR_S = IF(@GBR_S='', NULL, @GBR_S),
  GBR_R = IF(@GBR_R='', NULL, @GBR_R),
  ARA_S = IF(@ARA_S='', NULL, @ARA_S),
  ARA_R = IF(@ARA_R='', NULL, @ARA_R),
  ITA_S = IF(@ITA_S='', NULL, @ITA_S),
  ITA_R = IF(@ITA_R='', NULL, @ITA_R),
  NED_S = IF(@NED_S='', NULL, @NED_S),
  NED_R = IF(@NED_R='', NULL, @NED_R),
  GER_S = IF(@GER_S='', NULL, @GER_S),
  GER_R = IF(@GER_R='', NULL, @GER_R),
  CZE_S = IF(@CZE_S='', NULL, @CZE_S),
  CZE_R = IF(@CZE_R='', NULL, @CZE_R),
  AUT_S = IF(@AUT_S='', NULL, @AUT_S),
  AUT_R = IF(@AUT_R='', NULL, @AUT_R),
  HUN_S = IF(@HUN_S='', NULL, @HUN_S),
  HUN_R = IF(@HUN_R='', NULL, @HUN_R),
  CAT_S = IF(@CAT_S='', NULL, @CAT_S),
  CAT_R = IF(@CAT_R='', NULL, @CAT_R),
  RSM_S = IF(@RSM_S='', NULL, @RSM_S),
  RSM_R = IF(@RSM_R='', NULL, @RSM_R),
  JPN_S = IF(@JPN_S='', NULL, @JPN_S),
  JPN_R = IF(@JPN_R='', NULL, @JPN_R),
  INA_S = IF(@INA_S='', NULL, @INA_S),
  INA_R = IF(@INA_R='', NULL, @INA_R),
  AUS_S = IF(@AUS_S='', NULL, @AUS_S),
  AUS_R = IF(@AUS_R='', NULL, @AUS_R),
  MAL_S = IF(@MAL_S='', NULL, @MAL_S),
  MAL_R = IF(@MAL_R='', NULL, @MAL_R),
  POR_S = IF(@POR_S='', NULL, @POR_S),
  POR_R = IF(@POR_R='', NULL, @POR_R),
  VAL_S = IF(@VAL_S='', NULL, @VAL_S),
  VAL_R = IF(@VAL_R='', NULL, @VAL_R),
  puntos_totales = IF(@puntos_totales='', NULL, @puntos_totales);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/06_bmw_m_award.csv'
  INTO TABLE bmw_m_award
  CHARACTER SET utf8mb4
  FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
  LINES TERMINATED BY '\r\n'
  IGNORE 1 LINES
  (@pos,@numero,@piloto,@moto,@THA,@ARG,@AME,@QAT,@SPA,@FRA,@GBR,@ARA,@ITA,@NED,@GER,@CZE,@AUT,@HUN,@CAT,@RSM,@JPN,@INA,@AUS,@MAL,@POR,@VAL,@puntos_totales)
SET
  pos = IF(@pos='', NULL, @pos),
  numero = IF(@numero='', NULL, @numero),
  piloto = IF(@piloto='', NULL, @piloto),
  moto = IF(@moto='', NULL, @moto),
  THA = IF(@THA='', NULL, @THA),
  ARG = IF(@ARG='', NULL, @ARG),
  AME = IF(@AME='', NULL, @AME),
  QAT = IF(@QAT='', NULL, @QAT),
  SPA = IF(@SPA='', NULL, @SPA),
  FRA = IF(@FRA='', NULL, @FRA),
  GBR = IF(@GBR='', NULL, @GBR),
  ARA = IF(@ARA='', NULL, @ARA),
  ITA = IF(@ITA='', NULL, @ITA),
  NED = IF(@NED='', NULL, @NED),
  GER = IF(@GER='', NULL, @GER),
  CZE = IF(@CZE='', NULL, @CZE),
  AUT = IF(@AUT='', NULL, @AUT),
  HUN = IF(@HUN='', NULL, @HUN),
  CAT = IF(@CAT='', NULL, @CAT),
  RSM = IF(@RSM='', NULL, @RSM),
  JPN = IF(@JPN='', NULL, @JPN),
  INA = IF(@INA='', NULL, @INA),
  AUS = IF(@AUS='', NULL, @AUS),
  MAL = IF(@MAL='', NULL, @MAL),
  POR = IF(@POR='', NULL, @POR),
  VAL = IF(@VAL='', NULL, @VAL),
  puntos_totales = IF(@puntos_totales='', NULL, @puntos_totales);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/07_clasificacion_constructores.csv'
  INTO TABLE clasificacion_constructores
  CHARACTER SET utf8mb4
  FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
  LINES TERMINATED BY '\r\n'
  IGNORE 1 LINES
  (@pos,@constructor,@THA_S,@THA_R,@ARG_S,@ARG_R,@AME_S,@AME_R,@QAT_S,@QAT_R,@SPA_S,@SPA_R,@FRA_S,@FRA_R,@GBR_S,@GBR_R,@ARA_S,@ARA_R,@ITA_S,@ITA_R,@NED_S,@NED_R,@GER_S,@GER_R,@CZE_S,@CZE_R,@AUT_S,@AUT_R,@HUN_S,@HUN_R,@CAT_S,@CAT_R,@RSM_S,@RSM_R,@JPN_S,@JPN_R,@INA_S,@INA_R,@AUS_S,@AUS_R,@MAL_S,@MAL_R,@POR_S,@POR_R,@VAL_S,@VAL_R,@puntos_totales)
  SET
  pos = IF(@pos='', NULL, @pos),
  constructor = IF(@constructor='', NULL, @constructor),
  THA_S = IF(@THA_S='', NULL, @THA_S),
  THA_R = IF(@THA_R='', NULL, @THA_R),
  ARG_S = IF(@ARG_S='', NULL, @ARG_S),
  ARG_R = IF(@ARG_R='', NULL, @ARG_R),
  AME_S = IF(@AME_S='', NULL, @AME_S),
  AME_R = IF(@AME_R='', NULL, @AME_R),
  QAT_S = IF(@QAT_S='', NULL, @QAT_S),
  QAT_R = IF(@QAT_R='', NULL, @QAT_R),
  SPA_S = IF(@SPA_S='', NULL, @SPA_S),
  SPA_R = IF(@SPA_R='', NULL, @SPA_R),
  FRA_S = IF(@FRA_S='', NULL, @FRA_S),
  FRA_R = IF(@FRA_R='', NULL, @FRA_R),
  GBR_S = IF(@GBR_S='', NULL, @GBR_S),
  GBR_R = IF(@GBR_R='', NULL, @GBR_R),
  ARA_S = IF(@ARA_S='', NULL, @ARA_S),
  ARA_R = IF(@ARA_R='', NULL, @ARA_R),
  ITA_S = IF(@ITA_S='', NULL, @ITA_S),
  ITA_R = IF(@ITA_R='', NULL, @ITA_R),
  NED_S = IF(@NED_S='', NULL, @NED_S),
  NED_R = IF(@NED_R='', NULL, @NED_R),
  GER_S = IF(@GER_S='', NULL, @GER_S),
  GER_R = IF(@GER_R='', NULL, @GER_R),
  CZE_S = IF(@CZE_S='', NULL, @CZE_S),
  CZE_R = IF(@CZE_R='', NULL, @CZE_R),
  AUT_S = IF(@AUT_S='', NULL, @AUT_S),
  AUT_R = IF(@AUT_R='', NULL, @AUT_R),
  HUN_S = IF(@HUN_S='', NULL, @HUN_S),
  HUN_R = IF(@HUN_R='', NULL, @HUN_R),
  CAT_S = IF(@CAT_S='', NULL, @CAT_S),
  CAT_R = IF(@CAT_R='', NULL, @CAT_R),
  RSM_S = IF(@RSM_S='', NULL, @RSM_S),
  RSM_R = IF(@RSM_R='', NULL, @RSM_R),
  JPN_S = IF(@JPN_S='', NULL, @JPN_S),
  JPN_R = IF(@JPN_R='', NULL, @JPN_R),
  INA_S = IF(@INA_S='', NULL, @INA_S),
  INA_R = IF(@INA_R='', NULL, @INA_R),
  AUS_S = IF(@AUS_S='', NULL, @AUS_S),
  AUS_R = IF(@AUS_R='', NULL, @AUS_R),
  MAL_S = IF(@MAL_S='', NULL, @MAL_S),
  MAL_R = IF(@MAL_R='', NULL, @MAL_R),
  POR_S = IF(@POR_S='', NULL, @POR_S),
  POR_R = IF(@POR_R='', NULL, @POR_R),
  VAL_S = IF(@VAL_S='', NULL, @VAL_S),
  VAL_R = IF(@VAL_R='', NULL, @VAL_R),
  puntos_totales = IF(@puntos_totales='', NULL, @puntos_totales);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/08_clasificacion_equipos.csv'
  INTO TABLE clasificacion_equipos
  CHARACTER SET utf8mb4
  FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
  LINES TERMINATED BY '\r\n'
  IGNORE 1 LINES
  (@pos,@equipo,@tipo_equipo,@puntos_totales)
  SET
  pos = IF(@pos='', NULL, @pos),
  equipo = IF(@equipo='', NULL, @equipo),
  tipo_equipo = IF(@tipo_equipo='', NULL, @tipo_equipo),
  puntos_totales = IF(@puntos_totales='', NULL, @puntos_totales);


-- ============================================================
-- IMPOSICIÓN DE LAS CLAVES FORÁNEAS/FOREING KEY
-- Alterar las tablas que tengan Columnas que son FK de otras tablas. 
-- ============================================================
ALTER TABLE pilotos_participantes
	ADD UNIQUE uq_piloto (piloto);

ALTER TABLE clasificacion_constructores
	ADD UNIQUE uq_constructor (constructor);

ALTER TABLE clasificacion_equipos
	ADD UNIQUE uq_equipo (equipo);

ALTER TABLE resultados_gp
	ADD CONSTRAINT fk_resultados_calendario
	FOREIGN KEY (ronda)
	REFERENCES calendario(ronda);

ALTER TABLE clasificacion_pilotos
	ADD CONSTRAINT fk_clasificacion_piloto
	FOREIGN KEY (piloto)
	REFERENCES pilotos_participantes(piloto);

ALTER TABLE bmw_m_award
	ADD CONSTRAINT fk_bmw_piloto
	FOREIGN KEY (piloto)
	REFERENCES pilotos_participantes(piloto);

ALTER TABLE pilotos_participantes
	ADD CONSTRAINT fk_pilotos_constructor
	FOREIGN KEY (constructor)
	REFERENCES clasificacion_constructores(constructor);

ALTER TABLE pilotos_pruebas
	ADD CONSTRAINT fk_pruebas_constructor
	FOREIGN KEY (constructor)
	REFERENCES clasificacion_constructores(constructor);

ALTER TABLE clasificacion_pilotos
	ADD CONSTRAINT fk_pilotos_equipo
	FOREIGN KEY (equipo)
	REFERENCES clasificacion_equipos(equipo);


-- ============================================================
-- LIMPIEZA DE DATOS CON TRANSACCIONES
-- Modificar los datos obtenidos al cargar la BBDD para que posean un tipo de dato adecuado.
-- En este caso, se convertirán los datos de las columnas fecha_inicio y fecha_fin de la tabla calendario para que pasen de un formato tipo '2 de febrero' a '2025-02-28'.
-- En otras palabras, de VARCHAR a DATE.
-- En caso de que se produzca algún fallo, descomentar ROLLBACK (Punto 4. Opcional...) y ejecutarlo; previo a confirmar los cambios realizados con COMMIT.
-- ============================================================
-- 1. Iniciar la transacción de forma explícita para fecha_inicio
START TRANSACTION;
-- 2. Ejecutar la actualización masiva usando tu lógica de conversión
UPDATE calendario
SET fecha_inicio = STR_TO_DATE(
    CONCAT(
        '2025-',
        CASE 
            WHEN fecha_inicio LIKE '%enero%' THEN 1
            WHEN fecha_inicio LIKE '%febrero%' THEN 2
            WHEN fecha_inicio LIKE '%marzo%' THEN 3
            WHEN fecha_inicio LIKE '%abril%' THEN 4
            WHEN fecha_inicio LIKE '%mayo%' THEN 5
            WHEN fecha_inicio LIKE '%junio%' THEN 6
            WHEN fecha_inicio LIKE '%julio%' THEN 7
            WHEN fecha_inicio LIKE '%agosto%' THEN 8
            WHEN fecha_inicio LIKE '%septiembre%' THEN 9
            WHEN fecha_inicio LIKE '%octubre%' THEN 10
            WHEN fecha_inicio LIKE '%noviembre%' THEN 11
            WHEN fecha_inicio LIKE '%diciembre%' THEN 12
        END, '-',
        SUBSTRING_INDEX(fecha_inicio, ' ', 1)
    ),
    '%Y-%c-%e'
);
-- 3. Confirmar los cambios si todo salió bien
COMMIT;
-- 4. Opcional: Si ocurre un error inesperado antes del COMMIT, ejecuta la línea de abajo:
-- ROLLBACK;

-- 1. Iniciar la transacción de forma explícita para fecha_fin
START TRANSACTION;
-- 2. Ejecutar la actualización masiva usando tu lógica de conversión
UPDATE calendario
SET fecha_fin = STR_TO_DATE(
    CONCAT(
        '2025-',
        CASE 
            WHEN fecha_fin LIKE '%enero%' THEN 1
            WHEN fecha_fin LIKE '%febrero%' THEN 2
            WHEN fecha_fin LIKE '%marzo%' THEN 3
            WHEN fecha_fin LIKE '%abril%' THEN 4
            WHEN fecha_fin LIKE '%mayo%' THEN 5
            WHEN fecha_fin LIKE '%junio%' THEN 6
            WHEN fecha_fin LIKE '%julio%' THEN 7
            WHEN fecha_fin LIKE '%agosto%' THEN 8
            WHEN fecha_fin LIKE '%septiembre%' THEN 9
            WHEN fecha_fin LIKE '%octubre%' THEN 10
            WHEN fecha_fin LIKE '%noviembre%' THEN 11
            WHEN fecha_fin LIKE '%diciembre%' THEN 12
        END, '-',
        SUBSTRING_INDEX(fecha_fin, ' ', 1)
    ),
    '%Y-%c-%e'
);
-- 3. Confirmar los cambios si todo salió bien
COMMIT;
-- 4. Opcional: Si ocurre un error inesperado antes del COMMIT, ejecuta la línea de abajo:
-- ROLLBACK;


-- ============================================================
-- CREACIÓN de TABLA ESPECIAL
-- Para que el Diagrama E/R sea correcto, se tiene que crear una tabla intermedia entre las tablas resultados_gp y pilotos_participantes.
-- Esta tabla especial tendrá datos de ambas tablas para que se puedan relacionar entre sí.
-- ============================================================
CREATE TABLE IF NOT EXISTS resultados_gp_pilotos (
    id INT UNSIGNED AUTO_INCREMENT,
    ronda TINYINT UNSIGNED NOT NULL,
    piloto VARCHAR(80) NOT NULL,
    tipo_resultado ENUM('SPRINT_RACE', 'GANADOR', 'PUESTO2', 'PUESTO3', 'VUELTA_RAPIDA') NOT NULL,
    PRIMARY KEY (id)
)  ENGINE=INNODB;


-- ============================================================
-- CARGA DE DATOS TABLA ESPECIAL
-- ============================================================
INSERT INTO resultados_gp_pilotos (ronda, piloto, tipo_resultado)
	SELECT ronda, sprint_race, 'SPRINT_RACE'
		FROM resultados_gp
		WHERE sprint_race IS NOT NULL
		UNION ALL
	SELECT ronda, ganador, 'GANADOR'
		FROM resultados_gp
		WHERE ganador IS NOT NULL
		UNION ALL
	SELECT ronda, puesto2, 'PUESTO2'
		FROM resultados_gp
		WHERE puesto2 IS NOT NULL
		UNION ALL
	SELECT ronda, puesto3, 'PUESTO3'
		FROM resultados_gp
		WHERE puesto3 IS NOT NULL
		UNION ALL
	SELECT ronda, vuelta_rapida, 'VUELTA_RAPIDA'
		FROM resultados_gp
		WHERE vuelta_rapida IS NOT NULL;


-- ============================================================
-- IMPOSICIÓN DE LAS CLAVES FORÁNEAS/FOREING KEY
-- Alterar las tablas que tengan Columnas que son FK de otras tablas. 
-- ============================================================
ALTER TABLE resultados_gp_pilotos
	ADD CONSTRAINT fk_rgp_piloto
	FOREIGN KEY (piloto)
	REFERENCES pilotos_participantes(piloto);

ALTER TABLE resultados_gp_pilotos
	ADD CONSTRAINT fk_rgp_ronda
	FOREIGN KEY (ronda)
	REFERENCES resultados_gp(ronda);


-- ============================================================
-- CREACIÓN DE 2 VISTAS Y 1 FUNCIÓN
-- ============================================================
-- =====================================================
-- VIEW 1
-- Creación de una Vista para visualizar un resumen de los pilotos de la tabla 'clasificacion_pilotos'.
-- A continuación se comprueba que en efecto se ha creado correctamente con un SELECT.
-- =====================================================
CREATE OR REPLACE VIEW vw_resumen_pilotos AS
SELECT
    piloto,
    moto,
    equipo,
    puntos_totales
FROM clasificacion_pilotos;

-- =====================================================
-- VIEW 2
-- Creación de una Vista para visualizar aquellos pilotos que posean el título de 'ganador', 'sprint_race' y/o 'vuelta_rapida' con su respectivo tiempo ('vuelta_tiempo') de la tabla 'resultados_gp'.
-- A continuación se comprueba que en efecto se ha creado correctamente con un SELECT.
-- =====================================================
CREATE OR REPLACE VIEW vw_ganadores_gp AS
SELECT
    ronda,
    gran_premio AS 'Gran Premio',
    ganador AS Ganador,
    sprint_race AS 'Sprint Race',
    vuelta_rapida AS 'Vuelta Rápida',
    vuelta_tiempo AS 'Vuelta Rápida Tiempo'
FROM resultados_gp;

-- =====================================================
-- FUNCTION
-- Creación de una Función para filtrar aquellos pilotos que tengan: más de 400 puntos; entre 400 y 200 puntos; y el resto, es decir, que tengan menos de 200 puntos.
-- A continuación se comprueba la correcta creación de la Función con un SELECT referenciándose a la tabla 'clasificacion_pilotos'.
-- =====================================================
DROP FUNCTION IF EXISTS fn_categoria_puntos;
DELIMITER $$
CREATE FUNCTION fn_categoria_puntos(
    p_puntos INT
)
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
    RETURN CASE
        WHEN p_puntos >= 400 THEN 'Elite'
        WHEN p_puntos >= 200 THEN 'Competitivo'
        ELSE 'Desarrollo'
    END;
END $$
DELIMITER ;


/* =====================================================================
 NOTAS SOBRE LOS VALORES DE RESULTADO EN CARRERA
========================================================================
- Posición numérica (1-30): clasificado en esa posición
- Ret  = Retirado (DNF)
- DNS  = No salió (Did Not Start)
- INJ  = Baja por lesión / No participó por lesión
- WD   = Wildcard (invitado)
- DSQ  = Descalificado
- NPP  = No Participó en ese GP (no inscrito esa ronda)
- NC   = No clasificado o Finalizó fuera de los puntos (no puntuable)
========================================================================*/

/*========================================================================
Consultas de tipo SELECT para comprobar que se han añadido todos los datos que corresponden a cada tabla, ordenados por creación de tabla.
========================================================================
- Descomentar para realizar la comprobación.
*/
/*
SELECT * FROM calendario;
SELECT * FROM pilotos_participantes;
SELECT * FROM pilotos_pruebas;
SELECT * FROM resultados_gp;
SELECT * FROM clasificacion_pilotos;
SELECT * FROM bmw_m_award;
SELECT * FROM clasificacion_constructores;
SELECT * FROM clasificacion_equipos;
SELECT * FROM resultados_gp_pilotos;
SELECT * FROM vw_resumen_pilotos;
SELECT * FROM vw_ganadores_gp;
-- Uso de la función
SELECT piloto, puntos_totales, fn_categoria_puntos(puntos_totales) AS categoria FROM clasificacion_pilotos;
*/
