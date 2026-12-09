-- Actividad5.3: Solución
-- Autor: Jose Antonio
-- Fecha: 03/12/2026

-- 1. BORRAR LA BASE DE DATOS SI EXISTE
DROP DATABASE IF EXISTS tipos_datos;

-- 2. CREAR LA BASE DE DATOS
CREATE DATABASE tipos_datos
CHARACTER SET UTF8MB4
COLLATE UTF8MB4_GENERAL_CI;

-- 3. SELECCIONAR LA BASE DE DATOS
USE tipos_datos;

-- 4. BORRAR LA TABLA SI EXISTE
DROP TABLE IF EXISTS tipos_datos_num;

-- 5. CREAR LA TABLA
CREATE TABLE IF NOT EXISTS tipos_datos_num (
    id INT AUTO_INCREMENT PRIMARY KEY,
    num_camiseta TINYINT UNSIGNED,
    diferencia_goles SMALLINT,
    goles_afavor SMALLINT UNSIGNED,
    goles_encontra SMALLINT UNSIGNED,
    num_habitantes BIGINT UNSIGNED,
    humedad DECIMAL(3,2),
    precipitaciones DECIMAL(8,2),
    temperatura_maxima DECIMAL(5,2),
    temperatura_minima DECIMAL(5,2),
    velocidad_viento DECIMAL(5,2),
    altura DECIMAL(7,2),
    precio DECIMAL(10,2),
    sueldo DECIMAL(10,2),
    seno DOUBLE,
    coseno DOUBLE,
    tangente DOUBLE
);

-- 6. INSERTAR TRES REGISTROS
-- PRIMER REGISTRO: VALORES MAXIMOS
-- SEGUNDO REGISTRO: VALORES INTERMEDIOS
-- TERCER REGISTRO: VALORES MINIMOS

INSERT INTO tipos_datos_num (
    num_camiseta,
    diferencia_goles,
    goles_afavor,
    goles_encontra,
    num_habitantes,
    humedad,
    precipitaciones,
    temperatura_maxima,
    temperatura_minima,
    velocidad_viento,
    altura,
    precio,
    sueldo,
    seno,
    coseno,
    tangente
)
VALUES
(
    99,
    32767,
    65535,
    65535,
    18446744073709551615,
    1.00,
    999999.99,
    999.99,
    999.99,
    300.00,
    99999.99,
    99999999.99,
    99999999.99,
    1.000000000000000,
    1.000000000000000,
    999999999999999.0
),
(
    10,
    15,
    50,
    35,
    500000,
    0.50,
    25.50,
    30.50,
    15.50,
    80.00,
    1500.50,
    250.75,
    1800.50,
    0.500000000000000,
    0.500000000000000,
    0.577350269189626
),
(
    0,
    -32768,
    0,
    0,
    0,
    0.00,
    0.00,
    -999.99,
    -999.99,
    0.00,
    0.00,
    0.00,
    0.00,
    0.000000000000000,
    0.000000000000000,
    0.000000000000000
);

-- 7. COMPROBAR LOS REGISTROS INSERTADOS
SELECT * FROM tipos_datos_num;

-- 8. COMPROBAR EL NUMERO TOTAL DE REGISTROS
SELECT COUNT(*) AS total_registros
FROM tipos_datos_num;

-- 9. COMPROBAR LA ESTRUCTURA DE LA TABLA
DESCRIBE tipos_datos_num;

-- ============================================
-- FIN DE LA PRACTICA 5.3
-- ============================================
