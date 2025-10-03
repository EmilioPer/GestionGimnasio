
CREATE DATABASE DB_GYM;
GO
USE DB_GYM;
GO
---CREO TABLA PLANES 
CREATE TABLE Planes (
    id_plan INT PRIMARY KEY IDENTITY(1,1),
    nombre_plan NVARCHAR(50) NOT NULL,
    descripcion NVARCHAR(200),
    precio_mensual DECIMAL(10,2) NOT NULL
);
---CREO TABLA CLIENTES
CREATE TABLE Clientes (
    dni INT  PRIMARY KEY,
    nombre NVARCHAR(50) NOT NULL,
    apellido NVARCHAR(50) NOT NULL,
    telefono NVARCHAR(20) NOT NULL,
    direccion NVARCHAR(100),
    id_plan INT FOREIGN KEY REFERENCES Planes(id_plan)
);
---CREO TABLA ACTIVIDADES
CREATE TABLE Actividades (
    id_actividad INT PRIMARY KEY IDENTITY(1,1),
    nombre_actividad NVARCHAR(50) NOT NULL,
    descripcion NVARCHAR(200),
    dias NVARCHAR(100),
    horario NVARCHAR(50),
    id_plan INT FOREIGN KEY REFERENCES Planes(id_plan)
);
--:::::::::::::::: INSERTO DATO DE PRUEBA
INSERT INTO Planes (nombre_plan, descripcion, precio_mensual) VALUES
('Plan Básico', 'Acceso limitado a máquinas', 20000),
('Plan Musculación', 'Entrenamiento con pesas y fuerza', 30000),
('Plan Tonificación', 'Ejercicios para tonificar', 25000),
('Plan Completo', 'Acceso a todas las actividades y máquinas', 40000);

INSERT INTO Clientes (dni, nombre, apellido, telefono, direccion, id_plan) VALUES
(12345678, 'Juan', 'Pérez', '1122334455', 'Calle Falsa 123', 1),
(87654321, 'María', 'González', '1199887766', 'Av. Siempreviva 742', 2),
(45678912, 'Pedro', 'Martínez', '1144556677', 'San Martín 55', 4);

INSERT INTO Actividades (nombre_actividad, descripcion, dias, horario, id_plan) VALUES
('Yoga', 'Clases de yoga relajantes', 'Lunes y Miércoles', '18:00 - 19:00', 4),
('Spinning', 'Bicicletas fijas alta intensidad', 'Martes y Jueves', '19:00 - 20:00', 3),
('Zumba', 'Baile y cardio', 'Viernes', '20:00 - 21:00', 2);
