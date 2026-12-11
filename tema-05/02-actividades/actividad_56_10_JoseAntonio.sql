-- Actividad5.6
-- Autor: Jose Antonio
-- Fecha: 11/12/2026

-- Ejercicio 1.
USE test;

DROP TABLE IF EXISTS alumnos;
CREATE TABLE IF NOT EXISTS alumnos(
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(20),
    apellidos VARCHAR(45),
    dni CHAR(9),
    fecha_nac DATE,
    edad TINYINT UNSIGNED,
    poblacion VARCHAR(20),
    direccion VARCHAR(100),
    cpostal CHAR(5),
    provincia VARCHAR(20),
    nacionalidad VARCHAR(20),
    telefono VARCHAR(13),
    email VARCHAR(60)
);
-- Ejercicio 2.

DROP TABLE IF EXISTS articulos;

CREATE TABLE IF NOT EXISTS articulos (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    descripcion VARCHAR(255),
    referencia VARCHAR(30),
    precio_coste DECIMAL(10,2),
    precio_venta DECIMAL(10,2),
    descuento DECIMAL(5,2),
    imagen VARCHAR(255),
    categoria VARCHAR(50),
    stock INT UNSIGNED,
    stock_min INT UNSIGNED,
    stock_max INT UNSIGNED
);

-- Ejercicio 3.

DROP TABLE IF EXISTS registro_llegadas;

CREATE TABLE IF NOT EXISTS registro_llegadas (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    fecha_hora_salida DATETIME,
    fecha_hora_llegada DATETIME,
    tiempo_realizado TIME,
    id_corredor INT UNSIGNED
);