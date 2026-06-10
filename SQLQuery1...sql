-- 1. Crear la base de datos
CREATE DATABASE HospitalDB;
GO

-- 2. Seleccionar la base de datos
USE HospitalDB;
GO

-- 3. Crear tabla Pacientes
CREATE TABLE Pacientes (
    IdPaciente INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL,
    Correo NVARCHAR(100) NOT NULL UNIQUE,
    Telefono NVARCHAR(20) NULL,
    FechaRegistro DATE NOT NULL DEFAULT GETDATE()
);
GO

-- 4. Crear tabla Medicos
CREATE TABLE Medicos (
    IdMedico INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL,
    Correo NVARCHAR(100) NOT NULL UNIQUE,
    Especialidad NVARCHAR(100) NOT NULL
);
GO

-- 5. Crear tabla Especialidades
CREATE TABLE Especialidades (
    IdEspecialidad INT IDENTITY(1,1) PRIMARY KEY,
    NombreEspecialidad NVARCHAR(100) NOT NULL
);
GO

-- 6. Crear tabla Habitaciones
CREATE TABLE Habitaciones (
    IdHabitacion INT IDENTITY(1,1) PRIMARY KEY,
    Numero NVARCHAR(10) NOT NULL,
    Disponible BIT NOT NULL DEFAULT 1
);
GO

-- 7. Crear tabla Tratamientos
CREATE TABLE Tratamientos (
    IdTratamiento INT IDENTITY(1,1) PRIMARY KEY,
    NombreTratamiento NVARCHAR(100) NOT NULL,
    Costo DECIMAL(10,2) NOT NULL CHECK (Costo >= 0)
);
GO

-- 8. Crear tabla Medicamentos
CREATE TABLE Medicamentos (
    IdMedicamento INT IDENTITY(1,1) PRIMARY KEY,
    NombreMedicamento NVARCHAR(100) NOT NULL,
    Stock INT NOT NULL CHECK (Stock >= 0)
);
GO

-- 9. Crear tabla Citas
CREATE TABLE Citas (
    IdCita INT IDENTITY(1,1) PRIMARY KEY,
    IdPaciente INT NOT NULL,
    IdMedico INT NOT NULL,
    FechaCita DATETIME NOT NULL,
    Motivo NVARCHAR(255) NULL,
    CONSTRAINT FK_Citas_Pacientes FOREIGN KEY (IdPaciente) REFERENCES Pacientes(IdPaciente),
    CONSTRAINT FK_Citas_Medicos FOREIGN KEY (IdMedico) REFERENCES Medicos(IdMedico)
);
GO

-- 10. Crear tabla intermedia Tratamientos_Pacientes
CREATE TABLE Tratamientos_Pacientes (
    IdTratamientoPaciente INT IDENTITY(1,1) PRIMARY KEY,
    IdTratamiento INT NOT NULL,
    IdPaciente INT NOT NULL,
    FechaAsignacion DATE NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_TratamientosPacientes_Tratamientos FOREIGN KEY (IdTratamiento) REFERENCES Tratamientos(IdTratamiento),
    CONSTRAINT FK_TratamientosPacientes_Pacientes FOREIGN KEY (IdPaciente) REFERENCES Pacientes(IdPaciente)
);
GO

-- 11. Crear tabla intermedia Medicamentos_Tratamientos
CREATE TABLE Medicamentos_Tratamientos (
    IdMedicamentoTratamiento INT IDENTITY(1,1) PRIMARY KEY,
    IdMedicamento INT NOT NULL,
    IdTratamiento INT NOT NULL,
    Dosis NVARCHAR(100) NULL,
    CONSTRAINT FK_MedicamentosTratamientos_Medicamentos FOREIGN KEY (IdMedicamento) REFERENCES Medicamentos(IdMedicamento),
    CONSTRAINT FK_MedicamentosTratamientos_Tratamientos FOREIGN KEY (IdTratamiento) REFERENCES Tratamientos(IdTratamiento)
);
GO

-- 12. Agregar llave foránea entre Habitaciones y Pacientes
ALTER TABLE Pacientes
ADD IdHabitacion INT NULL;
GO

ALTER TABLE Pacientes
ADD CONSTRAINT FK_Pacientes_Habitaciones
FOREIGN KEY (IdHabitacion) REFERENCES Habitaciones(IdHabitacion);
GO

-- 13. Agregar llave foránea entre Especialidades y Medicos
ALTER TABLE Medicos
ADD IdEspecialidad INT NULL;
GO

ALTER TABLE Medicos
ADD CONSTRAINT FK_Medicos_Especialidades
FOREIGN KEY (IdEspecialidad) REFERENCES Especialidades(IdEspecialidad);
GO

USE HospitalDB;
GO

-- 14. Agregar NOT NULL en el nombre del paciente
ALTER TABLE Pacientes
ALTER COLUMN Nombre NVARCHAR(100) NOT NULL;
GO

-- 15. Agregar NOT NULL en el nombre del médico
ALTER TABLE Medicos
ALTER COLUMN Nombre NVARCHAR(100) NOT NULL;
GO

-- 16. Crear una restricción UNIQUE para el correo del paciente
ALTER TABLE Pacientes
ADD CONSTRAINT UQ_Pacientes_Correo UNIQUE (Correo);
GO

-- 17. Crear una restricción UNIQUE para el correo del médico
ALTER TABLE Medicos
ADD CONSTRAINT UQ_Medicos_Correo UNIQUE (Correo);
GO

-- 18. Agregar CHECK para el stock menor o igual a 0
ALTER TABLE Medicamentos
ADD CONSTRAINT CK_Medicamentos_Stock CHECK (Stock >= 0);
GO

-- 19. Agregar CHECK para salario mayor que 0
-- Si tu tabla Médicos tiene columna Salario, usa esto:
-- ALTER TABLE Medicos
-- ADD CONSTRAINT CK_Medicos_Salario CHECK (Salario > 0);
GO

-- 20. Agregar DEFAULT para fecha de registro
ALTER TABLE Pacientes
ADD CONSTRAINT DF_Pacientes_FechaRegistro DEFAULT GETDATE() FOR FechaRegistro;
GO

-- 21. Crear FOREIGN KEY entre Medicos y Especialidades
ALTER TABLE Medicos
ADD CONSTRAINT FK_Medicos_Especialidades
FOREIGN KEY (IdEspecialidad) REFERENCES Especialidades(IdEspecialidad);
GO

-- 22. Crear FOREIGN KEY entre Citas y Pacientes
ALTER TABLE Citas
ADD CONSTRAINT FK_Citas_Pacientes
FOREIGN KEY (IdPaciente) REFERENCES Pacientes(IdPaciente);
GO

-- 23. Crear FOREIGN KEY entre Citas y Medicos
ALTER TABLE Citas
ADD CONSTRAINT FK_Citas_Medicos
FOREIGN KEY (IdMedico) REFERENCES Medicos(IdMedico);
GO

-- 24. Crear FOREIGN KEY entre Tratamientos y Pacientes
ALTER TABLE Tratamientos_Pacientes
ADD CONSTRAINT FK_TratamientosPacientes_Tratamientos
FOREIGN KEY (IdTratamiento) REFERENCES Tratamientos(IdTratamiento);
GO

ALTER TABLE Tratamientos_Pacientes
ADD CONSTRAINT FK_TratamientosPacientes_Pacientes
FOREIGN KEY (IdPaciente) REFERENCES Pacientes(IdPaciente);
GO

-- 25. Crear FOREIGN KEY entre Medicamentos y Tratamientos
ALTER TABLE Medicamentos_Tratamientos
ADD CONSTRAINT FK_MedicamentosTratamientos_Medicamentos
FOREIGN KEY (IdMedicamento) REFERENCES Medicamentos(IdMedicamento);
GO

ALTER TABLE Medicamentos_Tratamientos
ADD CONSTRAINT FK_MedicamentosTratamientos_Tratamientos
FOREIGN KEY (IdTratamiento) REFERENCES Tratamientos(IdTratamiento);
GO

-- 26. Agregar columna teléfono a Pacientes
ALTER TABLE Pacientes
ADD Telefono NVARCHAR(20);
GO

-- 27. Agregar columna dirección a Pacientes
ALTER TABLE Pacientes
ADD Direccion NVARCHAR(150);
GO

-- 28. Agregar columna género
ALTER TABLE Pacientes
ADD Genero NVARCHAR(20);
GO

-- 29. Agregar columna tipo_sangre
ALTER TABLE Pacientes
ADD TipoSangre NVARCHAR(5);
GO

-- 30. Agregar columna fecha_nacimiento
ALTER TABLE Pacientes
ADD FechaNacimiento DATE;
GO

-- 31. Modificar tamaño del campo nombre
ALTER TABLE Pacientes
ALTER COLUMN Nombre NVARCHAR(150) NOT NULL;
GO

-- 32. Modificar tamaño del campo dirección
ALTER TABLE Pacientes
ALTER COLUMN Direccion NVARCHAR(250);
GO

-- 33. Agregar columna experiencia a Médicos
ALTER TABLE Medicos
ADD Experiencia NVARCHAR(100);
GO

-- 34. Agregar columna turno
ALTER TABLE Medicos
ADD Turno NVARCHAR(50);
GO

-- 35. Agregar columna observaciones
ALTER TABLE Citas
ADD Observaciones NVARCHAR(255);
GO

-- 36. Eliminar columna observaciones
ALTER TABLE Citas
DROP COLUMN Observaciones;
GO

-- 37. Agregar columna estado a Citas
ALTER TABLE Citas
ADD Estado NVARCHAR(30);
GO

-- 38. Agregar columna costo_consulta
ALTER TABLE Citas
ADD CostoConsulta DECIMAL(10,2);
GO

-- 39. Modificar tipo de dato del costo
ALTER TABLE Citas
ALTER COLUMN CostoConsulta FLOAT;
GO

-- 40. Agregar columna disponibilidad a Habitaciones
ALTER TABLE Habitaciones
ADD Disponibilidad NVARCHAR(20);
GO

-- 41. Eliminar una tabla temporal
DROP TABLE IF EXISTS #TablaTemporal;
GO

-- 42. Eliminar una restricción CHECK
ALTER TABLE Medicamentos
DROP CONSTRAINT CK_Medicamentos_Stock;
GO

-- 43. Eliminar una restricción UNIQUE
ALTER TABLE Pacientes
DROP CONSTRAINT UQ_Pacientes_Correo;
GO

-- 44. Eliminar una columna
ALTER TABLE Pacientes
DROP COLUMN Genero;
GO

-- 45. Eliminar una tabla de pruebas
DROP TABLE IF EXISTS TablaPruebas;
GO

-- 46. Crear y eliminar una tabla Auditoria
CREATE TABLE Auditoria (
    IdAuditoria INT IDENTITY(1,1) PRIMARY KEY,
    Descripcion NVARCHAR(200)
);
GO

DROP TABLE Auditoria;
GO

-- 47. Crear y eliminar una tabla Logs
CREATE TABLE Logs (
    IdLog INT IDENTITY(1,1) PRIMARY KEY,
    Mensaje NVARCHAR(200)
);
GO

DROP TABLE Logs;
GO

-- 48. Eliminar una FOREIGN KEY
ALTER TABLE Citas
DROP CONSTRAINT FK_Citas_Pacientes;
GO

-- 49. Eliminar una tabla MedicamentosPrueba
DROP TABLE IF EXISTS MedicamentosPrueba;
GO

-- 50. Eliminar una base de datos de pruebas
IF DB_ID('PruebasDB') IS NOT NULL
BEGIN
    DROP DATABASE PruebasDB;
END
GO

-- 51. Insertar 5 especialidades médicas
INSERT INTO Especialidades (NombreEspecialidad) VALUES
('Cardiología'),
('Pediatría'),
('Neurología'),
('Dermatología'),
('Ginecología');
GO

-- 52. Insertar 10 médicos
INSERT INTO Medicos (Nombre, Correo, Especialidad, IdEspecialidad, Experiencia, Turno) VALUES
('Juan Pérez', 'juan.perez@hospital.com', 'Cardiología', 1, '5 años', 'Mañana'),
('María López', 'maria.lopez@hospital.com', 'Pediatría', 2, '3 años', 'Tarde'),
('Carlos Ruiz', 'carlos.ruiz@hospital.com', 'Neurología', 3, '8 años', 'Noche'),
('Ana Torres', 'ana.torres@hospital.com', 'Dermatología', 4, '4 años', 'Mañana'),
('Luis Gómez', 'luis.gomez@hospital.com', 'Ginecología', 5, '6 años', 'Tarde'),
('Sofía Díaz', 'sofia.diaz@hospital.com', 'Cardiología', 1, '7 años', 'Noche'),
('Pedro Ramírez', 'pedro.ramirez@hospital.com', 'Pediatría', 2, '2 años', 'Mañana'),
('Laura Sánchez', 'laura.sanchez@hospital.com', 'Neurología', 3, '9 años', 'Tarde'),
('Miguel Herrera', 'miguel.herrera@hospital.com', 'Dermatología', 4, '4 años', 'Noche'),
('Carmen Flores', 'carmen.flores@hospital.com', 'Ginecología', 5, '10 años', 'Mañana');
GO

-- 53. Insertar 20 pacientes
INSERT INTO Pacientes (Nombre, Correo, Telefono, Direccion, Genero, TipoSangre, FechaNacimiento, FechaRegistro, IdHabitacion) VALUES
('Carlos Martínez', 'carlos.martinez@email.com', '88880001', 'Barrio Central', 'Masculino', 'O+', '1990-01-10', GETDATE(), NULL),
('Ana González', 'ana.gonzalez@email.com', '88880002', 'Barrio San Judas', 'Femenino', 'A+', '1988-02-14', GETDATE(), NULL),
('José López', 'jose.lopez@email.com', '88880003', 'Villa Fontana', 'Masculino', 'B+', '1992-03-20', GETDATE(), NULL),
('María Pérez', 'maria.perez@email.com', '88880004', 'Las Colinas', 'Femenino', 'O-', '1995-04-11', GETDATE(), NULL),
('Luis Ramírez', 'luis.ramirez@email.com', '88880005', 'Reparto Shick', 'Masculino', 'AB+', '1987-05-09', GETDATE(), NULL),
('Elena Morales', 'elena.morales@email.com', '88880006', 'Altamira', 'Femenino', 'A-', '1998-06-15', GETDATE(), NULL),
('Pedro Castillo', 'pedro.castillo@email.com', '88880007', 'Bolonia', 'Masculino', 'O+', '1991-07-22', GETDATE(), NULL),
('Sofía Herrera', 'sofia.herrera@email.com', '88880008', 'Los Robles', 'Femenino', 'B-', '1993-08-18', GETDATE(), NULL),
('Miguel Ruiz', 'miguel.ruiz@email.com', '88880009', 'Monseñor Lezcano', 'Masculino', 'A+', '1989-09-30', GETDATE(), NULL),
('Laura Fernández', 'laura.fernandez@email.com', '88880010', 'Jinotepe', 'Femenino', 'O+', '1996-10-05', GETDATE(), NULL),
('Rafael Gutiérrez', 'rafael.gutierrez@email.com', '88880011', 'Masaya', 'Masculino', 'AB-', '1994-11-12', GETDATE(), NULL),
('Patricia Molina', 'patricia.molina@email.com', '88880012', 'Granada', 'Femenino', 'A+', '1997-12-24', GETDATE(), NULL),
('Andrés Ortega', 'andres.ortega@email.com', '88880013', 'Chinandega', 'Masculino', 'B+', '1999-01-16', GETDATE(), NULL),
('Daniela Rivas', 'daniela.rivas@email.com', '88880014', 'León', 'Femenino', 'O-', '2000-02-28', GETDATE(), NULL),
('Javier Mendoza', 'javier.mendoza@email.com', '88880015', 'Estelí', 'Masculino', 'A+', '1986-03-03', GETDATE(), NULL),
('Claudia Vega', 'claudia.vega@email.com', '88880016', 'Matagalpa', 'Femenino', 'B+', '1993-04-17', GETDATE(), NULL),
('Ricardo Silva', 'ricardo.silva@email.com', '88880017', 'Rivas', 'Masculino', 'O+', '1991-05-21', GETDATE(), NULL),
('Paola Jiménez', 'paola.jimenez@email.com', '88880018', 'Jinotega', 'Femenino', 'AB+', '1998-06-29', GETDATE(), NULL),
('Sergio Castro', 'sergio.castro@email.com', '88880019', 'Bluefields', 'Masculino', 'A-', '1985-07-13', GETDATE(), NULL),
('Natalia Pérez', 'natalia.perez@email.com', '88880020', 'Ocotal', 'Femenino', 'O+', '1997-08-08', GETDATE(), NULL);
GO

-- 54. Insertar 15 citas
INSERT INTO Citas (IdPaciente, IdMedico, FechaCita, Motivo, Estado, CostoConsulta) VALUES
(1, 1, GETDATE(), 'Consulta general', 'Pendiente', 500),
(2, 2, DATEADD(DAY, 1, GETDATE()), 'Control pediátrico', 'Programada', 450),
(3, 3, DATEADD(DAY, 2, GETDATE()), 'Dolor de cabeza', 'Programada', 600),
(4, 4, DATEADD(DAY, 3, GETDATE()), 'Revisión dermatológica', 'Programada', 550),
(5, 5, DATEADD(DAY, 4, GETDATE()), 'Control ginecológico', 'Programada', 700),
(6, 6, GETDATE(), 'Dolor en el pecho', 'Pendiente', 800),
(7, 7, DATEADD(DAY, 5, GETDATE()), 'Consulta infantil', 'Programada', 400),
(8, 8, DATEADD(DAY, 6, GETDATE()), 'Examen neurológico', 'Programada', 900),
(9, 9, GETDATE(), 'Erupción en la piel', 'Pendiente', 300),
(10, 10, DATEADD(DAY, 7, GETDATE()), 'Chequeo general', 'Programada', 650),
(11, 1, DATEADD(DAY, 8, GETDATE()), 'Seguimiento', 'Programada', 500),
(12, 2, DATEADD(DAY, 9, GETDATE()), 'Vacunación', 'Programada', 350),
(13, 3, DATEADD(DAY, 10, GETDATE()), 'Tratamiento neurológico', 'Programada', 750),
(14, 4, DATEADD(DAY, 11, GETDATE()), 'Control de piel', 'Programada', 520),
(15, 5, DATEADD(DAY, 12, GETDATE()), 'Consulta especializada', 'Programada', 700);
GO

-- 55. Insertar 10 habitaciones
INSERT INTO Habitaciones (Numero, Disponible, Disponibilidad) VALUES
('101', 1, 'Disponible'),
('102', 0, 'Ocupada'),
('103', 1, 'Disponible'),
('104', 0, 'Ocupada'),
('105', 1, 'Disponible'),
('106', 1, 'Disponible'),
('107', 0, 'Ocupada'),
('108', 1, 'Disponible'),
('109', 0, 'Ocupada'),
('110', 1, 'Disponible');
GO

-- 56. Insertar 10 tratamientos
INSERT INTO Tratamientos (NombreTratamiento, Costo) VALUES
('Terapia Física', 1200),
('Quimioterapia', 5000),
('Radioterapia', 4500),
('Rehabilitación', 1800),
('Cirugía Menor', 7000),
('Control de Diabetes', 1500),
('Control de Hipertensión', 1300),
('Tratamiento Respiratorio', 2000),
('Terapia Psicológica', 1000),
('Tratamiento Cardiaco', 8000);
GO

-- 57. Insertar 20 medicamentos
INSERT INTO Medicamentos (NombreMedicamento, Stock) VALUES
('Paracetamol', 100),
('Ibuprofeno', 120),
('Amoxicilina', 80),
('Omeprazol', 90),
('Loratadina', 70),
('Diclofenaco', 60),
('Metformina', 110),
('Losartán', 50),
('Aspirina', 130),
('Salbutamol', 40),
('Cetirizina', 75),
('Dexametasona', 55),
('Azitromicina', 65),
('Clorfeniramina', 95),
('Naproxeno', 85),
('Tramadol', 30),
('Ranitidina', 45),
('Insulina', 25),
('Vitamina C', 140),
('Suero Oral', 150);
GO

USE HospitalDB;
GO

-- 58. Insertar pacientes con todos los campos
INSERT INTO Pacientes (Nombre, Correo, Telefono, Direccion, Genero, TipoSangre, FechaNacimiento, FechaRegistro, IdHabitacion) VALUES
('Carlos Martínez', 'carlos.martinez@email.com', '88880001', 'Barrio Central', 'Masculino', 'O+', '1990-01-10', GETDATE(), NULL),
('Ana González', 'ana.gonzalez@email.com', '88880002', 'Barrio San Judas', 'Femenino', 'A+', '1988-02-14', GETDATE(), NULL),
('José López', 'jose.lopez@email.com', '88880003', 'Villa Fontana', 'Masculino', 'B+', '1992-03-20', GETDATE(), NULL),
('María Pérez', 'maria.perez@email.com', '88880004', 'Las Colinas', 'Femenino', 'O-', '1995-04-11', GETDATE(), NULL),
('Luis Ramírez', 'luis.ramirez@email.com', '88880005', 'Reparto Shick', 'Masculino', 'AB+', '1987-05-09', GETDATE(), NULL);
GO

-- 59. Insertar médicos especialistas
INSERT INTO Medicos (Nombre, Correo, Especialidad, IdEspecialidad, Experiencia, Turno) VALUES
('Juan Pérez', 'juan.perez@hospital.com', 'Cardiología', 1, '5 años', 'Mañana'),
('María López', 'maria.lopez@hospital.com', 'Pediatría', 2, '3 años', 'Tarde'),
('Carlos Ruiz', 'carlos.ruiz@hospital.com', 'Neurología', 3, '8 años', 'Noche'),
('Ana Torres', 'ana.torres@hospital.com', 'Dermatología', 4, '4 años', 'Mañana'),
('Luis Gómez', 'luis.gomez@hospital.com', 'Ginecología', 5, '6 años', 'Tarde');
GO

-- 60. Insertar citas con fecha actual
INSERT INTO Citas (IdPaciente, IdMedico, FechaCita, Motivo, Estado, CostoConsulta) VALUES
(1, 1, GETDATE(), 'Consulta general', 'Pendiente', 500),
(2, 2, GETDATE(), 'Control pediátrico', 'Pendiente', 450),
(3, 3, GETDATE(), 'Dolor de cabeza', 'Pendiente', 600),
(4, 4, GETDATE(), 'Revisión dermatológica', 'Pendiente', 550),
(5, 5, GETDATE(), 'Control ginecológico', 'Pendiente', 700);
GO

-- 61. Insertar citas futuras
INSERT INTO Citas (IdPaciente, IdMedico, FechaCita, Motivo, Estado, CostoConsulta) VALUES
(1, 2, DATEADD(DAY, 1, GETDATE()), 'Seguimiento médico', 'Programada', 500),
(2, 3, DATEADD(DAY, 2, GETDATE()), 'Estudio neurológico', 'Programada', 650),
(3, 4, DATEADD(DAY, 3, GETDATE()), 'Control de piel', 'Programada', 550),
(4, 5, DATEADD(DAY, 4, GETDATE()), 'Chequeo especializado', 'Programada', 700),
(5, 1, DATEADD(DAY, 5, GETDATE()), 'Consulta de control', 'Programada', 500);
GO

-- 62. Insertar habitaciones ocupadas
INSERT INTO Habitaciones (Numero, Disponible, Disponibilidad) VALUES
('101', 0, 'Ocupada'),
('102', 0, 'Ocupada'),
('103', 0, 'Ocupada'),
('104', 0, 'Ocupada'),
('105', 0, 'Ocupada');
GO

-- 63. Insertar habitaciones disponibles
INSERT INTO Habitaciones (Numero, Disponible, Disponibilidad) VALUES
('106', 1, 'Disponible'),
('107', 1, 'Disponible'),
('108', 1, 'Disponible'),
('109', 1, 'Disponible'),
('110', 1, 'Disponible');
GO

-- 64. Insertar tratamientos activos
INSERT INTO Tratamientos (NombreTratamiento, Costo) VALUES
('Terapia Física', 1200),
('Quimioterapia', 5000),
('Radioterapia', 4500),
('Rehabilitación', 1800),
('Tratamiento Cardiaco', 8000);
GO

-- 65. Insertar tratamientos finalizados
INSERT INTO Tratamientos (NombreTratamiento, Costo) VALUES
('Tratamiento Respiratorio Finalizado', 2000),
('Terapia Psicológica Finalizada', 1000),
('Control de Diabetes Finalizado', 1500),
('Control de Hipertensión Finalizado', 1300),
('Cirugía Menor Finalizada', 7000);
GO


USE HospitalDB;
GO

-- 66. Actualizar teléfono de un paciente
UPDATE Pacientes
SET Telefono = '88889999'
WHERE IdPaciente = 1;
GO

-- 67. Actualizar dirección de un paciente
UPDATE Pacientes
SET Direccion = 'Residencial Las Palmas'
WHERE IdPaciente = 2;
GO

-- 68. Actualizar salario de un médico
-- Tu tabla Medicos NO tiene columna Salario.
-- Primero debes crearla si el ejercicio lo exige:

ALTER TABLE Medicos
ADD Salario DECIMAL(10,2);
GO

UPDATE Medicos
SET Salario = 25000
WHERE IdMedico = 1;
GO

-- 69. Actualizar turno de un médico
UPDATE Medicos
SET Turno = 'Noche'
WHERE IdMedico = 2;
GO

-- 70. Cambiar estado de una cita
UPDATE Citas
SET Estado = 'Completada'
WHERE IdCita = 1;
GO

-- 71. Actualizar costo de consulta
UPDATE Citas
SET CostoConsulta = 750
WHERE IdCita = 2;
GO

-- 72. Actualizar nombre de especialidad
UPDATE Especialidades
SET NombreEspecialidad = 'Cardiología Avanzada'
WHERE IdEspecialidad = 1;
GO

-- 73. Actualizar disponibilidad de habitación
UPDATE Habitaciones
SET Disponibilidad = 'Ocupada',
    Disponible = 0
WHERE IdHabitacion = 6;
GO

-- 74. Actualizar tratamiento activo
UPDATE Tratamientos
SET NombreTratamiento = 'Terapia Física Intensiva'
WHERE IdTratamiento = 1;
GO

-- 75. Actualizar medicamento
UPDATE Medicamentos
SET NombreMedicamento = 'Paracetamol Extra'
WHERE IdMedicamento = 1;
GO

-- 76. Actualizar correo de paciente
UPDATE Pacientes
SET Correo = 'nuevo.correo@email.com'
WHERE IdPaciente = 3;
GO

-- 77. Actualizar correo de médico
UPDATE Medicos
SET Correo = 'nuevo.medico@hospital.com'
WHERE IdMedico = 3;
GO

-- 78. Actualizar fecha de cita
UPDATE Citas
SET FechaCita = DATEADD(DAY, 15, GETDATE())
WHERE IdCita = 4;
GO

-- 79. Actualizar experiencia del médico
UPDATE Medicos
SET Experiencia = '12 años'
WHERE IdMedico = 4;
GO

-- 80. Actualizar tipo de sangre
UPDATE Pacientes
SET TipoSangre = 'AB+'
WHERE IdPaciente = 5;
GO


-- 81. Eliminar un paciente específico
DELETE FROM Pacientes
WHERE IdPaciente = 10;
GO

-- 82. Eliminar una cita
DELETE FROM Citas
WHERE IdCita = 10;
GO

-- 83. Eliminar un medicamento
DELETE FROM Medicamentos
WHERE IdMedicamento = 10;
GO

-- 84. Eliminar una habitación
DELETE FROM Habitaciones
WHERE IdHabitacion = 10;
GO

-- 85. Eliminar un tratamiento
DELETE FROM Tratamientos
WHERE IdTratamiento = 10;
GO

-- 86. Eliminar citas canceladas
DELETE FROM Citas
WHERE Estado = 'Cancelada';
GO

-- 87. Eliminar pacientes sin citas
DELETE FROM Pacientes
WHERE IdPaciente NOT IN (
    SELECT DISTINCT IdPaciente
    FROM Citas
);
GO

-- 88. Eliminar habitaciones vacías
DELETE FROM Habitaciones
WHERE Disponible = 1;
GO

-- 89. Eliminar medicamentos vencidos
-- Si tu tabla Medicamentos tiene la columna FechaVencimiento

DELETE FROM Medicamentos
WHERE FechaVencimiento < GETDATE();
GO

-- 90. Eliminar registros de prueba
DELETE FROM Pacientes
WHERE Nombre LIKE '%Prueba%';
GO

-- 91. Mostrar todos los pacientes
SELECT *
FROM Pacientes;
GO

-- 92. Mostrar todos los médicos
SELECT *
FROM Medicos;
GO

-- 93. Mostrar todas las especialidades
SELECT *
FROM Especialidades;
GO

-- 94. Mostrar todas las citas
SELECT *
FROM Citas;
GO

-- 95. Mostrar pacientes ordenados por apellido
SELECT *
FROM Pacientes
ORDER BY Apellido;
GO

-- 96. Mostrar médicos ordenados por salario
-- Si agregaste la columna Salario en el Módulo VI

SELECT *
FROM Medicos
ORDER BY Salario DESC;
GO

-- 97. Mostrar citas del día actual
SELECT *
FROM Citas
WHERE CAST(FechaCita AS DATE) = CAST(GETDATE() AS DATE);
GO

-- 98. Mostrar habitaciones disponibles
SELECT *
FROM Habitaciones
WHERE Disponible = 1;
GO

-- 99. Mostrar cantidad de pacientes registrados
SELECT COUNT(*) AS CantidadPacientes
FROM Pacientes;
GO

-- 100. Mostrar cantidad de citas por médico
SELECT
    IdMedico,
    COUNT(*) AS CantidadCitas
FROM Citas
GROUP BY IdMedico;
GO

