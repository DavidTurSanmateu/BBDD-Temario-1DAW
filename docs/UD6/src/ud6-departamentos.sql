CREATE DATABASE ud6_departamentos CHARACTER SET utf8mb4 COLLATE utf8mb4_es_0900_as_cs;
USE ud6_departamentos;

CREATE TABLE departamentos (
    cod_dpt VARCHAR(5) PRIMARY KEY,
    nombre_dpt VARCHAR(50),
    ubicacion VARCHAR(30)
);

CREATE TABLE empleados (
    dni VARCHAR(9) PRIMARY KEY,
    nombre_emp VARCHAR(50),
    especialidad VARCHAR(30),
    fecha_alta DATE,
    dpt VARCHAR(5),
    FOREIGN KEY (dpt) REFERENCES departamentos(cod_dpt)
);

CREATE TABLE proyectos (
    cod_proy VARCHAR(5) PRIMARY KEY,
    nombre VARCHAR(50),
    fecha_inicio DATE,
    responsable VARCHAR(9),
    dpto VARCHAR(5),
    FOREIGN KEY (responsable) REFERENCES empleados(dni),
    FOREIGN KEY (dpto) REFERENCES departamentos(cod_dpt)
);


INSERT INTO departamentos VALUES
('ADM', 'Administración', 'Planta quinta U2'),
('ALM', 'Almacén', 'Planta baja U1'),
('COM', 'Comercial', 'Planta tercera U3'),
('CONT', 'Contabilidad', 'Planta quinta U1'),
('INF', 'Informática', 'Planta sótano U3');


INSERT INTO empleados VALUES
('12345678A', 'Alberto Gil', 'Contable', '2010-12-10', 'CONT'),
('23456789B', 'Mariano Sanz', 'Informática', '2011-10-04', 'INF'),
('34567890C', 'Iván Gómez', 'Ventas', '2012-07-20', 'COM'),
('45678901D', 'Ana Silván', 'Informática', '2012-11-25', 'INF'),
('56789012E', 'María Cuadrado', 'Ventas', '2013-04-02', 'COM'),
('67890123A', 'Roberto Milán', 'Logística', '2010-02-05', 'ALM');


INSERT INTO proyectos VALUES
('MAD20', 'Repsol, S.A.', '2012-02-10', '12345678A', 'CONT'),
('TO451', 'Consejería de Educación', '2012-05-24', '23456789B', 'INF'),
('V324', 'Oceanográfico', '2012-09-29', NULL, NULL);