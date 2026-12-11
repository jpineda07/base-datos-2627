-- Actividad 5.8
-- Autor: Jose Antonio
-- Fecha: 11/12/2026

-- Práctica 5.8 Restricciones PRIMARY KEY y FOREIGN KEY

-- 1. Base de Datos. Crear la Base Horarios
DROP DATABASE IF EXISTS Horarios;
CREATE DATABASE IF NOT EXISTS Horarios;
USE Horarios;

-- 2. Tabla Departamentos
DROP TABLE IF EXISTS departamentos;
CREATE TABLE IF NOT EXISTS departamentos (
    id INT UNSIGNED AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    cod_departamento CHAR(3) NOT NULL,
    CONSTRAINT pk_departamentos PRIMARY KEY (id),
    CONSTRAINT uq_cod_departamento UNIQUE (cod_departamento)
);

-- 3. Tabla Profesor
DROP TABLE IF EXISTS Profesor;
CREATE TABLE IF NOT EXISTS Profesor (
    id INT UNSIGNED AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    fecha_ingreso DATE NOT NULL,
    especialidad VARCHAR(100) NOT NULL,
    nrp VARCHAR(20) NOT NULL,
    id_departamento INT UNSIGNED,
    CONSTRAINT pk_profesor PRIMARY KEY (id),
    CONSTRAINT uq_nrp UNIQUE (nrp),
    CONSTRAINT fk_profesor_departamento FOREIGN KEY (id_departamento)
        REFERENCES departamentos(id)
);

-- 4. Tabla Asignatura
DROP TABLE IF EXISTS Asignatura;
CREATE TABLE IF NOT EXISTS Asignatura (
    id INT UNSIGNED AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    nivel CHAR(4) NOT NULL,
    cod_asignatura CHAR(7) NOT NULL,
    horas INT UNSIGNED NOT NULL,
    id_departamento INT UNSIGNED,
    CONSTRAINT pk_asignatura PRIMARY KEY (id),
    CONSTRAINT uq_cod_asignatura UNIQUE (cod_asignatura),
    CONSTRAINT fk_asignatura_departamento FOREIGN KEY (id_departamento)
        REFERENCES departamentos(id)
);

-- 5. Tabla Horario
DROP TABLE IF EXISTS Horario;
CREATE TABLE IF NOT EXISTS Horario (
    id INT UNSIGNED AUTO_INCREMENT,
    profesor_id INT UNSIGNED NOT NULL,
    dia TINYINT UNSIGNED NOT NULL,
    tramo TINYINT UNSIGNED NOT NULL,
    turno TINYINT UNSIGNED NOT NULL,
    id_asignatura INT UNSIGNED NOT NULL,
    horas TINYINT UNSIGNED NOT NULL,
    CONSTRAINT pk_horario PRIMARY KEY (id),
    CONSTRAINT fk_horario_profesor FOREIGN KEY (profesor_id)
        REFERENCES Profesor(id),
    CONSTRAINT fk_horario_asignatura FOREIGN KEY (id_asignatura)
        REFERENCES Asignatura(id)
);
