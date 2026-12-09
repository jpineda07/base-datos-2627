-- Actividad5.2: Solución
-- Autor: Jose Antonio
-- Fecha: 03/12/2026

-- Ejercicio 1.
-- Crear la base de datos ajedrez, usar siempre la cláusula IF NOT EXIST. Indicar el juego de caracteres y la colección establecida por defecto 

-- 1. Crear la base de datos ajedrez (con IF NOT EXISTS y juego de caracteres por defecto)
CREATE DATABASE IF NOT EXISTS ajedrez
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

-- 2. Modificar la base de datos ajedrez (juego de caracteres internacional)
ALTER DATABASE ajedrez
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

-- 3. Eliminar la base de datos ajedrez
DROP DATABASE IF EXISTS ajedrez;

-- 4. Crear la base de datos futbol con utf16 y colección utf16_general_ci
CREATE DATABASE futbol
CHARACTER SET utf16
COLLATE utf16_general_ci;

-- 5. Modificar la base de datos futbol al juego de caracteres UTF8MB4 y utf8mb4_general_ci
ALTER DATABASE futbol
CHARACTER SET utf8mb4
COLLATE utf8mb4_general_ci;

-- 6. Eliminar definitivamente la base de datos futbol
DROP DATABASE IF EXISTS futbol;