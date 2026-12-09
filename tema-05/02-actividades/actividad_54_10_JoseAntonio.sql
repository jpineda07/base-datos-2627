-- Actividad5.4
-- Autor: Jose Antonio
-- Fecha: 03/12/2026

-- 1. SELECCIONAR LA BASE DE DATOS
USE tipos_datos;

-- 2. BORRAR LA TABLA SI EXISTE
DROP TABLE IF EXISTS tipos_datos_string;

-- 3. CREAR LA TABLA
CREATE TABLE IF NOT EXISTS tipos_datos_string (
    id INT AUTO_INCREMENT PRIMARY KEY,
    codigo_postal CHAR(5),
    telefono VARCHAR(20),
    apellidos VARCHAR(100),
    nombre VARCHAR(50),
    nombre_acronimo VARCHAR(30),
    historial LONGTEXT,
    direccion VARCHAR(150),
    provincia VARCHAR(50),
    observaciones TEXT,
    contenido_libro LONGTEXT,
    categoria ENUM('Primera', 'Segunda', 'Tercera', 'Regional'),
    create_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_at DATETIME DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP
);

-- 4. INSERTAR TRES REGISTROS
-- REGISTRO 1
INSERT INTO tipos_datos_string VALUES (
    NULL,
    '18001',
    '+34600111222',
    'Garcia Lopez',
    'Carlos',
    'C.G.L.',
    'Paciente de 35 años. Historial de revisiones médicas y seguimiento general.',
    'Calle Mayor 15',
    'Granada',
    'Alumno responsable, trabajador y participativo en clase.',
    'Este es el contenido de ejemplo del primer libro. Contiene varios párrafos de texto para demostrar el uso de LONGTEXT.',
    'Primera',
    DEFAULT,
    DEFAULT
);

-- REGISTRO 2
INSERT INTO tipos_datos_string VALUES (
    NULL,
    '28001',
    '+34600222333',
    'Martinez Sanchez',
    'Ana',
    'A.M.S.',
    'Paciente de 42 años. Revisiones periódicas y seguimiento de salud.',
    'Avenida de la Constitucion 25',
    'Madrid',
    'Alumno con buen comportamiento y buenas calificaciones.',
    'Este es el contenido de ejemplo del segundo libro. El campo LONGTEXT permite almacenar grandes cantidades de texto.',
    'Segunda',
    DEFAULT,
    DEFAULT
);

-- REGISTRO 3
INSERT INTO tipos_datos_string VALUES (
    NULL,
    '41001',
    '+34600333444',
    'Rodriguez Perez',
    'Lucia',
    'L.R.P.',
    'Paciente de 28 años. Sin incidencias destacables en su historial.',
    'Calle Sevilla 8',
    'Sevilla',
    'Alumno que necesita mejorar algunos aspectos de su rendimiento académico.',
    'Este es el contenido de ejemplo del tercer libro. Se pueden almacenar textos extensos sin problemas.',
    'Regional',
    DEFAULT,
    DEFAULT
);

-- 5. COMPROBAR LOS REGISTROS INSERTADOS
SELECT * FROM tipos_datos_string;

-- 6. COMPROBAR EL NUMERO DE REGISTROS
SELECT COUNT(*) AS total_registros
FROM tipos_datos_string;

-- 7. COMPROBAR LA ESTRUCTURA DE LA TABLA
DESCRIBE tipos_datos_string;