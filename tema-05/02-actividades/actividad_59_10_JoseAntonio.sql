-- Actividad 5.9
-- Autor: Jose Antonio
-- Fecha: 11/12/2026

-- Práctica 5.9 - Restricciones DEFAULT

DROP DATABASE IF EXISTS RestriccionesDefault;
CREATE DATABASE IF NOT EXISTS RestriccionesDefault
    CHARACTER SET utf8
    COLLATE utf8_general_ci;

USE RestriccionesDefault;

-- 1. Tabla ResDEFAULT
DROP TABLE IF EXISTS resdefault;
CREATE TABLE IF NOT EXISTS resdefault (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    poblacion VARCHAR(30) DEFAULT 'Ubrique',
    provincia VARCHAR(30) DEFAULT 'Cádiz',
    nacionalidad VARCHAR(30) DEFAULT 'España',
    precio DECIMAL(10,2) DEFAULT 10.20,
    sueldo DECIMAL(10,2) DEFAULT 1500.00,
    fecha_hora_llegada DATETIME DEFAULT CURRENT_TIMESTAMP,
    fecha_llegada DATE DEFAULT (CURRENT_DATE),
    hora_llegada TIME DEFAULT (CURRENT_TIME),
    casado BOOLEAN DEFAULT 1,
    carnet_conducir BOOLEAN DEFAULT 1
);

-- 2. Añadir al menos 3 registros válidos en la tabla
INSERT INTO resdefault () VALUES ();
INSERT INTO resdefault (poblacion, precio, casado) VALUES ('Zahara de la Sierra', 25.50, 0);
INSERT INTO resdefault (poblacion, provincia, sueldo, carnet_conducir) VALUES ('Arcos de la Frontera', 'Cádiz', 1850.00, 1);
