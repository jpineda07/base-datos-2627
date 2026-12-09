-- Actividad5.5
-- Autor: Jose Antonio
-- Fecha: 03/12/2026

-- 1. SELECCIONAR LA BASE DE DATOS
USE tipos_datos;

-- 2. BORRAR LA TABLA SI EXISTE
DROP TABLE IF EXISTS tipo_datos_fechas;

-- 3. CREAR LA TABLA
CREATE TABLE IF NOT EXISTS tipo_datos_fechas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fecha_nacimiento DATE,
    fecha_hora_nacimiento DATETIME,
    hora_llegada TIME,
    hora_salida TIME,
    anno_nacimiento YEAR,
    anno_fundacion YEAR,
    fecha_hora_salida DATETIME(3),
    fecha_hora_llegada DATETIME(3),
    fecha_hora_actual DATETIME(1),
    edad TINYINT UNSIGNED,
    create_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_at DATETIME DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP
);

-- 4. INSERTAR TRES REGISTROS

-- REGISTRO 1
INSERT INTO tipo_datos_fechas VALUES (
    NULL,
    '1985-03-15',
    '1985-03-15 10:30:00',
    '08:00:00',
    '17:00:00',
    1985,
    1900,
    '2026-12-09 18:30:45.123',
    '2026-12-09 08:15:30.456',
    '2026-12-09 12:30:45.1',
    41,
    DEFAULT,
    DEFAULT
);

-- REGISTRO 2
INSERT INTO tipo_datos_fechas VALUES (
    NULL,
    '2000-07-20',
    '2000-07-20 14:45:00',
    '09:00:00',
    '15:00:00',
    2000,
    1950,
    '2026-12-09 15:20:30.250',
    '2026-12-09 09:10:15.750',
    '2026-12-09 11:20:30.5',
    26,
    DEFAULT,
    DEFAULT
);

-- REGISTRO 3
INSERT INTO tipo_datos_fechas VALUES (
    NULL,
    '2020-01-01',
    '2020-01-01 06:00:00',
    '07:00:00',
    '12:00:00',
    2020,
    2020,
    '2026-12-09 12:00:00.001',
    '2026-12-09 07:00:00.001',
    '2026-12-09 08:00:00.1',
    6,
    DEFAULT,
    DEFAULT
);

-- 5. COMPROBAR LOS REGISTROS INSERTADOS
SELECT * FROM tipo_datos_fechas;

-- 6. COMPROBAR EL NUMERO DE REGISTROS
SELECT COUNT(*) AS total_registros
FROM tipo_datos_fechas;

-- 7. COMPROBAR LA ESTRUCTURA DE LA TABLA
DESCRIBE tipo_datos_fechas;
