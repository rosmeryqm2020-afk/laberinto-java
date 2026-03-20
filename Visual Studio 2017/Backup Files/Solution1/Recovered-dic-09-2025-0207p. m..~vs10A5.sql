------------------------------------------------------------
-- ELIMINAR TABLAS SI EXISTEN (EVITA CONFLICTOS)
------------------------------------------------------------
IF OBJECT_ID('Horarios', 'U') IS NOT NULL DROP TABLE Horarios;
IF OBJECT_ID('Aulas', 'U') IS NOT NULL DROP TABLE Aulas;
IF OBJECT_ID('Docentes', 'U') IS NOT NULL DROP TABLE Docentes;
IF OBJECT_ID('Carreras', 'U') IS NOT NULL DROP TABLE Carreras;
IF OBJECT_ID('BloquesAula', 'U') IS NOT NULL DROP TABLE BloquesAula;
GO


------------------------------------------------------------
-- TABLA BloquesAula
------------------------------------------------------------
CREATE TABLE BloquesAula(
    Id INT PRIMARY KEY,
    Nombre NVARCHAR(50),
    Descripcion NVARCHAR(200),
    AulasInicio INT,
    AulasFin INT,
    Activo CHAR(1)
);
GO

INSERT INTO BloquesAula (Id, Nombre, Descripcion, AulasInicio, AulasFin, Activo)
VALUES (1, N'A', N'bloque A', 201, 501, '1');
GO


------------------------------------------------------------
-- TABLA Carreras
------------------------------------------------------------
CREATE TABLE Carreras(
    IdCarrera INT PRIMARY KEY,
    NombreCarrera NVARCHAR(150),
    Facultad NVARCHAR(150)
);
GO

INSERT INTO Carreras VALUES
(1, 'Medicina', 'Ciencias de la Salud'),
(2, 'Odontología', 'Ciencias de la Salud'),
(3, 'Enfermería', 'Ciencias de la Salud'),
(4, 'Bioquímica y Farmacia', 'Ciencias de la Salud'),
(5, 'Ingeniería de Sistemas', 'Ingeniería'),
(6, 'Administración de Empresas', 'Económicas'),
(7, 'Ingeniería Comercial', 'Económicas'),
(8, 'Derecho', 'Jurídicas'),
(9, 'Psicología', 'Jurídicas'),
(10, 'Turismo', 'Empresariales'),
(11, 'Periodismo', 'Jurídicas'),
(12, 'Contaduría Pública', 'Económicas'),
(13, 'Ingeniería Economía', 'Ingenierías'),
(14, 'Administración de Hotelería y Turismo', 'Empresariales'),
(15, 'Diseño Gráfico y Producción Crossmedia', 'Tecnologías'),
(16, 'Publicidad y Marketing', 'Tecnologías'),
(17, '', '');
GO


------------------------------------------------------------
-- TABLA Docentes
------------------------------------------------------------
CREATE TABLE Docentes(
    IdDocente INT PRIMARY KEY,
    Nombre NVARCHAR(100),
    Apellido NVARCHAR(100),
    Correo NVARCHAR(150),
    Telefono NVARCHAR(30)
);
GO

INSERT INTO Docentes VALUES
(1, 'Ana', 'Gonzales', 'ana.gonzales@unifranz.edu.bo', '78912345'),
(2, 'Luis', 'Mamani', 'luis.mamani@unifranz.edu.bo', '76543210'),
(3, 'Carla', 'Quispe', 'carla.quispe@unifranz.edu.bo', '77788990'),
(4, 'Marco', 'Flores', 'marco.flores@unifranz.edu.bo', '69988777'),
(5, 'Daniela', 'Rojas', 'daniela.rojas@unifranz.edu.bo', '75566789'),
(6, 'Esteban', 'Choque', 'esteban.choque@unifranz.edu.bo', '71234567'),
(7, 'Paola', 'Fernández', 'paola.fernandez@unifranz.edu.bo', '70123456'),
(8, 'Javier', 'Cruz', 'javier.cruz@unifranz.edu.bo', '78521364'),
(9, 'Rosa', 'Apaza', 'rosa.apaza@unifranz.edu.bo', '76452890'),
(10, 'Hernán', 'Salvatierra', 'hernan.salvatierra@unifranz.edu.bo', '74563218'),
(11, 'María', 'Quispe', 'maria.quispe@unifranz.edu.bo', '70000001'),
(12, 'Carlos', 'Mamani', 'carlos.mamani@unifranz.edu.bo', '70000002'),
(13, 'Lucía', 'Rojas', 'lucia.rojas@unifranz.edu.bo', '70000003'),
(14, 'Jorge', 'Fernández', 'jorge.fernandez@unifranz.edu.bo', '70000004'),
(15, 'Ana', 'Salazar', 'ana.salazar@unifranz.edu.bo', '70000005'),
(16, 'Pedro', 'Gutiérrez', 'pedro.gutierrez@unifranz.edu.bo', '70000006'),
(17, 'Sonia', 'Pérez', 'sonia.perez@unifranz.edu.bo', '70000007'),
(18, 'Daniel', 'López', 'daniel.lopez@unifranz.edu.bo', '70000008'),
(19, 'Natalia', 'Cruz', 'natalia.cruz@unifranz.edu.bo', '70000009'),
(20, 'Héctor', 'Vargas', 'hector.vargas@unifranz.edu.bo', '70000010'),
(21, 'Miguel', 'Torrez', 'miguel.torrez@unifranz.edu.bo', '71122334'),
(22, 'Julia', 'Arce', 'julia.arce@unifranz.edu.bo', '72133455'),
(23, 'Renato', 'Padilla', 'renato.padilla@unifranz.edu.bo', '73122111'),
(24, 'Claudia', 'Rivas', 'claudia.rivas@unifranz.edu.bo', '74455667'),
(25, 'Jhonatan', 'Lopez', 'jhonatan.lopez@unifranz.edu.bo', '70111223'),
(26, 'Eliana', 'Soto', 'eliana.soto@unifranz.edu.bo', '73344556'),
(27, 'Roberto', 'Aguirre', 'roberto.aguirre@unifranz.edu.bo', '76678890'),
(28, 'Lucero', 'Medina', 'lucero.medina@unifranz.edu.bo', '79911223'),
(29, 'Fabián', 'Vega', 'fabian.vega@unifranz.edu.bo', '75599887'),
(30, 'Gabriela', 'Ortiz', 'gabriela.ortiz@unifranz.edu.bo', '74455678');
GO


------------------------------------------------------------
-- TABLA Aulas
------------------------------------------------------------
CREATE TABLE Aulas(
    IdAula INT PRIMARY KEY,
    Codigo NVARCHAR(50),
    Capacidad INT,
    Bloque INT,
    Piso INT,
    FOREIGN KEY (Bloque) REFERENCES BloquesAula(Id)
);
GO

-- TODOS LOS 61 INSERTS ORIGINALES
INSERT INTO Aulas (IdAula, Codigo, Capacidad, Bloque, Piso) VALUES
(1, 'LAB-A1', 25, 1, 2),
(2, 'LAB-A2', 25, 1, 2),
(3, '300', 40, 1, 3),
(4, '301', 40, 1, 3),
(5, '302', 40, 1, 3),
(6, '303', 40, 1, 3),
(7, '304', 40, 1, 3),
(8, '305', 40, 1, 3),
(9, '306', 40, 1, 3),
(10, '307', 40, 1, 3),
(11, '308', 40, 1, 3),
(12, '400', 40, 1, 4),
(13, '401', 40, 1, 4),
(14, '402', 40, 1, 4),
(15, '403', 40, 1, 4),
(16, '404', 40, 1, 4),
(17, '405', 40, 1, 4),
(18, '406', 40, 1, 4),
(19, '407', 40, 1, 4),
(20, '408', 40, 1, 4),
(21, '500', 45, 1, 5),
(22, '501', 45, 1, 5),
(23, '502', 45, 1, 5),
(24, '503', 45, 1, 5),
(25, '504', 45, 1, 5),
(26, '505', 45, 1, 5),
(27, '506', 45, 1, 5),
(28, '507', 45, 1, 5),
(29, '508', 45, 1, 5),
(30, '400', 35, 1, 4),
(31, '401', 35, 1, 4),
(32, '402', 35, 1, 4),
(33, '403', 35, 1, 4),
(34, '404', 35, 1, 4),
(35, '405', 35, 1, 4),
(36, '406', 35, 1, 4),
(37, '407', 35, 1, 4),
(38, '500', 35, 1, 5),
(39, '501', 35, 1, 5),
(40, '502', 35, 1, 5),
(41, '503', 35, 1, 5),
(42, '504', 35, 1, 5),
(43, '505', 35, 1, 5),
(44, '506', 35, 1, 5),
(45, '507', 35, 1, 5),
(46, '600', 35, 1, 6),
(47, '601', 35, 1, 6),
(48, '602', 35, 1, 6),
(49, '603', 35, 1, 6),
(50, '604', 35, 1, 6),
(51, '605', 35, 1, 6),
(52, '606', 35, 1, 6),
(53, '607', 35, 1, 6),
(54, '700', 35, 1, 7),
(55, '701', 35, 1, 7),
(56, '702', 35, 1, 7),
(57, '703', 35, 1, 7),
(58, '704', 35, 1, 7),
(59, '705', 35, 1, 7),
(60, '706', 35, 1, 7),
(61, '707', 35, 1, 7);
GO


------------------------------------------------------------
-- TABLA Horarios
------------------------------------------------------------
CREATE TABLE Horarios(
    IdHorario INT PRIMARY KEY,
    IdDocente INT,
    IdAula INT,
    Dia NVARCHAR(50),
    HoraInicio TIME,
    HoraFin TIME,
    IdCarrera INT,
    FOREIGN KEY (IdDocente) REFERENCES Docentes(IdDocente),
    FOREIGN KEY (IdAula) REFERENCES Aulas(IdAula),
    FOREIGN KEY (IdCarrera) REFERENCES Carreras(IdCarrera)
);
GO

-- INSERTS REALES (IDOCENTE, IDAULA, HORAINICIO, HORAFIN, ETC.)
INSERT INTO Horarios VALUES
(1, 1, 1, 'Lunes', '08:00', '10:00', 5),
(2, 2, 3, 'Martes', '10:00', '12:00', 12),
(3, 3, 5, 'Miércoles', '14:00', '16:00', 6),
(4, 4, 8, 'Jueves', '08:00', '10:00', 8),
(5, 5, 10, 'Viernes', '10:00', '12:00', 3);
GO

