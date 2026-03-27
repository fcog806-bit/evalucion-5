-- ==========================================
-- EVALUACIÓN MÓDULO 3 - CLÍNICA VETERINARIA
-- ==========================================

-- 1. CREACIÓN DE TABLAS Y RELACIONES
-- ------------------------------------------

CREATE TABLE Dueno (
    id_dueno SERIAL PRIMARY KEY,
    nombre VARCHAR(100),
    direccion VARCHAR(200),
    telefono VARCHAR(20)
);

CREATE TABLE Profesional (
    id_profesional SERIAL PRIMARY KEY,
    nombre VARCHAR(100),
    especialidad VARCHAR(100)
);

CREATE TABLE Mascota (
    id_mascota SERIAL PRIMARY KEY,
    nombre VARCHAR(100),
    tipo VARCHAR(50),
    fecha_nacimiento DATE,
    id_dueno INT,
    FOREIGN KEY (id_dueno) REFERENCES Dueno(id_dueno)
);

CREATE TABLE Atencion (
    id_atencion SERIAL PRIMARY KEY,
    fecha_atencion DATE,
    descripcion TEXT,
    id_mascota INT,
    id_profesional INT,
    FOREIGN KEY (id_mascota) REFERENCES Mascota(id_mascota),
    FOREIGN KEY (id_profesional) REFERENCES Profesional(id_profesional)
);

-- 2. INSERCIÓN DE DATOS DE PRUEBA
-- ------------------------------------------

INSERT INTO Dueno (nombre, direccion, telefono) VALUES
('Juan Pérez', 'Calle Falsa 123', '555-1234'),
('Ana Gómez', 'Avenida Siempre Viva 456', '555-5678'),
('Carlos Ruiz', 'Calle 8 de Octubre 789', '555-8765');

INSERT INTO Profesional (nombre, especialidad) VALUES
('Dr. Martínez', 'Veterinario General'),
('Dr. Pérez', 'Dermatología'),
('Dr. López', 'Cardiología');

INSERT INTO Mascota (nombre, tipo, fecha_nacimiento, id_dueno) VALUES
('Rex', 'Perro', '2020-05-10', 1),
('Luna', 'Gato', '2019-02-20', 2),
('Fido', 'Perro', '2021-03-15', 3);

INSERT INTO Atencion (fecha_atencion, descripcion, id_mascota, id_profesional) VALUES
('2025-03-01', 'Chequeo general', 1, 1),
('2025-03-05', 'Tratamiento dermatológico', 2, 2),
('2025-03-07', 'Consulta cardiológica', 3, 3);

-- 3. CONSULTAS SOLICITADAS EN LA RÚBRICA
-- ------------------------------------------

-- A. Obtener todos los dueños y sus mascotas
SELECT d.nombre AS Nombre_Dueno, m.nombre AS Nombre_Mascota, m.tipo
FROM Dueno d
JOIN Mascota m ON d.id_dueno = m.id_dueno;

-- B. Obtener las atenciones realizadas a las mascotas con detalles del profesional
SELECT m.nombre AS Mascota, a.fecha_atencion, a.descripcion, p.nombre AS Profesional
FROM Atencion a
JOIN Mascota m ON a.id_mascota = m.id_mascota
JOIN Profesional p ON a.id_profesional = p.id_profesional;

-- C. Contar la cantidad de atenciones por profesional
SELECT p.nombre AS Profesional, COUNT(a.id_atencion) AS Total_Atenciones
FROM Profesional p
LEFT JOIN Atencion a ON p.id_profesional = a.id_profesional
GROUP BY p.id_profesional, p.nombre;

-- 4. ACTUALIZACIÓN Y ELIMINACIÓN
-- ------------------------------------------

-- Actualizar dirección de un dueño
UPDATE Dueno
SET direccion = 'Nueva Avenida Principal 321'
WHERE id_dueno = 1;

-- Eliminar una atención
DELETE FROM Atencion
WHERE id_atencion = 2;

-- 5. TRANSACCIÓN (Punto fuerte de la evaluación)
-- ------------------------------------------

BEGIN;

-- Agregar una nueva mascota para Ana Gómez (id_dueno = 2)
INSERT INTO Mascota (nombre, tipo, fecha_nacimiento, id_dueno)
VALUES ('Michi', 'Gato', '2023-08-15', 2);

-- Registrar nueva atención para la mascota recién creada (id_mascota = 4)
INSERT INTO Atencion (fecha_atencion, descripcion, id_mascota, id_profesional)
VALUES (CURRENT_DATE, 'Chequeo inicial cachorro', 4, 1);

-- Actualizar teléfono de la dueña
UPDATE Dueno
SET telefono = '555-0000'
WHERE id_dueno = 2;

-- Confirmar cambios
COMMIT;