-- Actividad 5.7
-- Autor: Jose Antonio
-- Fecha: 11/12/2026

-- Práctica 5.7 Restricciones NOT NULL Y UNIQUE

USE test;

DROP TABLE IF EXISTS pacientes;

CREATE TABLE IF NOT EXISTS pacientes (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(20) NOT NULL,
    apellidos VARCHAR(45) NOT NULL,
    nss CHAR(12) NOT NULL UNIQUE,
    email VARCHAR(60),
    telefono VARCHAR(13),
    poblacion VARCHAR(20) NOT NULL,
    expediente VARCHAR(20) NOT NULL UNIQUE,
    dni CHAR(9) NOT NULL UNIQUE,
    historial_clinico TEXT NOT NULL,
    fecha_nac DATE NOT NULL,
    edad TINYINT UNSIGNED NOT NULL
);
