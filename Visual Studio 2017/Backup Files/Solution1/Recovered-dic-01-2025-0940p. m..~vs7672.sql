-- Script completo para ControlAsistencia
IF, DB_ID('ControlAsistenciaMODACADB') IS NOT NULL
    DROP DATABASE ControlAsistenciaMODACADB;
GO

CREATE DATABASE ControlAsistenciaMODACADB;
GO
USE ControlAsistenciaMODACADB;
GO

-- Tablas existentes
CREATE TABLE Carreras (
    IdCarrera INT IDENTITY(1,1) PRIMARY KEY,
    NombreCarrera VARCHAR(150),
    Facultad VARCHAR(150)
);
GO

CREATE TABLE Aulas (
    IdAula INT IDENTITY(1,1) PRIMARY KEY,
    Codigo VARCHAR(50),
    Capacidad INT,
    Ubicacion VARCHAR(150)
);
GO

CREATE TABLE Docentes (
    IdDocente INT IDENTITY(1,1) PRIMARY KEY,
    Nombre VARCHAR(100),
    Apellido VARCHAR(100),
    Correo VARCHAR(150),
    Telefono VARCHAR(20),
    IdCarrera INT,
    FOREIGN KEY (IdCarrera) REFERENCES Carreras(IdCarrera)
);
GO

CREATE TABLE Horarios (
    IdHorario INT IDENTITY(1,1) PRIMARY KEY,
    IdDocente INT,
    IdAula INT,
    IdCarrera INT,
    Dia VARCHAR(50),
    HoraInicio TIME,
    HoraFin TIME,
    FOREIGN KEY (IdDocente) REFERENCES Docentes(IdDocente),
    FOREIGN KEY (IdAula) REFERENCES Aulas(IdAula),
    FOREIGN KEY (IdCarrera) REFERENCES Carreras(IdCarrera)
);
GO

-- NUEVAS TABLAS PARA EL MÓDULO DE REPORTES
CREATE TABLE Asistencias (
    IdAsistencia INT IDENTITY(1,1) PRIMARY KEY,
    IdDocente INT,
    IdHorario INT,
    Fecha DATE,
    HoraLlegada TIME,
    EstadoAsistencia VARCHAR(50), -- 'Presente', 'Tardanza', 'Ausente'
    Observaciones VARCHAR(500),
    FOREIGN KEY (IdDocente) REFERENCES Docentes(IdDocente),
    FOREIGN KEY (IdHorario) REFERENCES Horarios(IdHorario)
);
GO

CREATE TABLE Permisos (
    IdPermiso INT IDENTITY(1,1) PRIMARY KEY,
    IdDocente INT,
    FechaSolicitud DATE,
    FechaPermiso DATE,
    Motivo VARCHAR(200),
    Estado VARCHAR(50), -- 'Pendiente', 'Aprobado', 'Rechazado'
    Observaciones VARCHAR(500),
    FOREIGN KEY (IdDocente) REFERENCES Docentes(IdDocente)
);
GO

CREATE TABLE Recuperatorios (
    IdRecuperatorio INT IDENTITY(1,1) PRIMARY KEY,
    IdDocente INT,
    IdHorarioOriginal INT,
    FechaRecuperatorio DATE,
    HoraInicio TIME,
    HoraFin TIME,
    Motivo VARCHAR(200),
    Estado VARCHAR(50), -- 'Programado', 'Realizado', 'Cancelado'
    FOREIGN KEY (IdDocente) REFERENCES Docentes(IdDocente),
    FOREIGN KEY (IdHorarioOriginal) REFERENCES Horarios(IdHorario)
);
GO

CREATE TABLE QuejasReclamos (
    IdQueja INT IDENTITY(1,1) PRIMARY KEY,
    IdDocente INT,
    FechaQueja DATE,
    Tipo VARCHAR(100), -- 'Queja', 'Reclamo'
    Descripcion VARCHAR(1000),
    Estado VARCHAR(50), -- 'Pendiente', 'En Proceso', 'Resuelto'
    Respuesta VARCHAR(1000),
    FOREIGN KEY (IdDocente) REFERENCES Docentes(IdDocente)
);
GO

CREATE TABLE Usuarios (
    IdUsuario INT IDENTITY(1,1) PRIMARY KEY,
    NombreUsuario VARCHAR(100),
    Correo VARCHAR(150),
    Contraseña VARCHAR(255),
    Rol VARCHAR(50) -- 'Administrador', 'JefeCarrera', 'ControlAsistencia', 'Docente'
);
GO

-- DATOS DE PRUEBA
INSERT INTO Carreras (NombreCarrera, Facultad) VALUES
('Medicina', 'Ciencias de la Salud'),
('Odontología', 'Ciencias de la Salud'),
('Enfermería', 'Ciencias de la Salud'),
('Bioquímica y Farmacia', 'Ciencias de la Salud'),
('Administración de Empresas', 'Ciencias Empresariales'),
('Contaduría Pública', 'Ciencias Empresariales'),
('Ingeniería Comercial', 'Ciencias Empresariales'),
('Administración de Hotelería y Turismo', 'Ciencias Empresariales'),
('Psicología', 'Ciencias Sociales y Jurídicas'),
('Derecho', 'Ciencias Sociales y Jurídicas');
GO

INSERT INTO Aulas (Codigo, Capacidad, Ubicacion) VALUES
('A-101', 40, 'Bloque A - Primer Piso'),
('A-102', 35, 'Bloque A - Primer Piso'),
('A-201', 45, 'Bloque A - Segundo Piso'),
('B-101', 30, 'Bloque B - Planta Baja'),
('B-202', 50, 'Bloque B - Segundo Piso'),
('LAB-1', 25, 'Laboratorio - Biomedicas'),
('LAB-2', 30, 'Laboratorio - Sistemas'),
('AUD-1', 120, 'Auditorio Central'),
('C-103', 40, 'Bloque C - Primer Piso'),
('C-204', 35, 'Bloque C - Segundo Piso');
GO

INSERT INTO Docentes (Nombre, Apellido, Correo, Telefono, IdCarrera) VALUES
('Ana', 'Gonzales', 'ana.gonzales@unifranz.edu.bo', '78912345', 1),
('Luis', 'Mamani', 'luis.mamani@unifranz.edu.bo', '76543210', 2),
('Carla', 'Quispe', 'carla.quispe@unifranz.edu.bo', '77788990', 3),
('Marco', 'Flores', 'marco.flores@unifranz.edu.bo', '69988777', 4),
('Daniela', 'Rojas', 'daniela.rojas@unifranz.edu.bo', '75566789', 5),
('Esteban', 'Choque', 'esteban.choque@unifranz.edu.bo', '71234567', 6),
('Paola', 'Fernández', 'paola.fernandez@unifranz.edu.bo', '70123456', 7),
('Javier', 'Cruz', 'javier.cruz@unifranz.edu.bo', '78521364', 8),
('Rosa', 'Apaza', 'rosa.apaza@unifranz.edu.bo', '76452890', 9),
('Hernán', 'Salvatierra', 'hernan.salvatierra@unifranz.edu.bo', '74563218', 10);
GO

INSERT INTO Horarios (IdDocente, IdAula, IdCarrera, Dia, HoraInicio, HoraFin) VALUES
(1, 1, 1, 'Lunes', '08:00:00', '10:00:00'),
(2, 2, 2, 'Martes', '10:00:00', '12:00:00'),
(3, 3, 3, 'Miércoles', '14:00:00', '16:00:00'),
(4, 4, 4, 'Jueves', '09:00:00', '11:00:00'),
(5, 5, 5, 'Viernes', '13:00:00', '15:00:00'),
(6, 6, 6, 'Lunes', '07:30:00', '09:00:00'),
(7, 7, 7, 'Martes', '11:00:00', '13:00:00'),
(8, 8, 8, 'Miércoles', '08:00:00', '10:00:00'),
(9, 9, 9, 'Jueves', '15:00:00', '17:00:00'),
(10, 10, 10, 'Viernes', '10:00:00', '12:00:00');
GO

-- Datos de prueba para asistencias
INSERT INTO Asistencias (IdDocente, IdHorario, Fecha, HoraLlegada, EstadoAsistencia, Observaciones) VALUES
(1, 1, '2024-01-15', '08:05:00', 'Tardanza', 'Llegó 5 minutos tarde'),
(1, 1, '2024-01-22', '08:00:00', 'Presente', 'Asistencia puntual'),
(2, 2, '2024-01-16', '10:00:00', 'Presente', 'Asistencia normal'),
(3, 3, '2024-01-17', '14:15:00', 'Tardanza', 'Llegó 15 minutos tarde'),
(4, 4, '2024-01-18', '09:00:00', 'Presente', 'Asistencia puntual');
GO

-- Datos de prueba para permisos
INSERT INTO Permisos (IdDocente, FechaSolicitud, FechaPermiso, Motivo, Estado, Observaciones) VALUES
(1, '2024-01-10', '2024-01-20', 'Consulta médica', 'Aprobado', 'Permiso por salud'),
(2, '2024-01-12', '2024-01-25', 'Asuntos personales', 'Pendiente', 'Esperando aprobación'),
(3, '2024-01-08', '2024-01-15', 'Capacitación', 'Aprobado', 'Permiso para curso');
GO

-- Datos de prueba para usuarios
INSERT INTO Usuarios (NombreUsuario, Correo, Contraseña, Rol) VALUES
('admin', 'admin@unifranz.edu.bo', 'admin123', 'Administrador'),
('jefe_medicina', 'jefe.medicina@unifranz.edu.bo', 'jefe123', 'JefeCarrera'),
('control_asistencia', 'control@unifranz.edu.bo', 'control123', 'ControlAsistencia'),
('docente_ana', 'ana.gonzales@unifranz.edu.bo', 'docente123', 'Docente');
GO