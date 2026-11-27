CREATE DATABASE bbdd_proyecto2_ej1;
USE bbdd_proyecto2_ej1;
CREATE TABLE profesores (
dni VARCHAR (9) PRIMARY KEY,
nombre VARCHAR (30) NOT NULL -- NOT NULL hace que no pueda quedar vacío el nombre.
); 
INSERT INTO profesores (dni, nombre)
VALUES ('12345678A', 'Ana García');
SHOW DATABASES;
SELECT * FROM profesores;
INSERT INTO profesores (dni, nombre)
VALUES ('87654321B', 'Carlos López');
SELECT * FROM profesores;
INSERT INTO profesores (dni, nombre)
VALUES ('11223344C', 'Elena Martínez');
SELECT * FROM profesores;
CREATE TABLE telefonos_profesores (
    FK_dni VARCHAR(9) NOT NULL,
    telefono VARCHAR(9) NOT NULL,
    PRIMARY KEY (FK_dni, telefono),
    FOREIGN KEY (FK_dni) REFERENCES profesores(dni)
);
SELECT * FROM telefonos_profesores;
INSERT INTO telefonos_profesores (FK_dni, telefono)
VALUES ('12345678A', '600112233');
INSERT INTO telefonos_profesores (FK_dni, telefono)
VALUES
    ('12345678A', '611223344'),
    ('87654321B', '622334455');
SELECT * FROM telefonos_profesores;
CREATE TABLE cursos (
codigo VARCHAR (3) NOT NULL,
edicion INT NOT NULL,
nombre VARCHAR (100) NOT NULL,
fecha_inicio date NOT NULL,
fecha_fin date NOT NULL,
FK_dni VARCHAR (9) NOT NULL,
PRIMARY KEY (codigo, edicion),
-- No se permite eliminar un profesor mientras tenga cursos asignados.
FOREIGN KEY (FK_dni) REFERENCES profesores(dni) -- REFERENCES indica a donde se obtiene el dato que será FK de esta tabla.
ON DELETE RESTRICT ON UPDATE CASCADE, -- UPDATE CASCADE actualiza automáticamente todos el DNI en todos los cursos relacionados.
-- RESTRICT me impediría hacer cambios mientras haya registros referenciados.
CHECK (fecha_fin > fecha_inicio) -- El check comprueba que le fecha de fin tiene que ser posterior a la fecha de incio.
);
SELECT * FROM cursos;
INSERT INTO cursos (codigo, edicion, nombre, fecha_inicio, fecha_fin, FK_dni)
VALUES ('C01', 1, 'Bases de Datos Avanzadas', '2026-10-01', '2026-12-15', '12345678A');
INSERT INTO cursos (codigo, edicion, nombre, fecha_inicio, fecha_fin, FK_dni)
VALUES 
	('C01', 2, 'Bases de Datos Avanzadas', '2027-01-10', '2027-03-30', '12345678A'),
	('C02', 1, 'Redes Locales', '2026-11-01', '2027-02-01', '87654321B');
CREATE TABLE modulos (
    FK_codigo VARCHAR(3) NOT NULL,
    FK_edicion INT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    PRIMARY KEY (FK_codigo, FK_edicion, nombre),
    FOREIGN KEY (FK_codigo, FK_edicion)
        REFERENCES cursos(codigo, edicion)
);
SELECT * FROM modulos; 
INSERT INTO modulos (FK_codigo, FK_edicion, nombre)
VALUES 
	('C01', 1, 'Introducción a SQL'),
    ('C01', 1, 'Optimización de consultas'),
    ('C02', 1, 'Configuración de Switches');
SELECT dni, nombre
FROM profesores;
SELECT * FROM cursos
WHERE fecha_inicio > '2026-09-01'; -- Filtro los cursos que hayan tenido fecha de incio posterior a la indicada.
SHOW CREATE TABLE cursos;