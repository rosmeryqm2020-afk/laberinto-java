
CREATE DATABASE AlbergueGenesisDB;
GO
USE AlbergueGenesisDB;
GO

-- =========================
-- TABLAS
-- =========================
CREATE TABLE Usuarios (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    NombreCompleto NVARCHAR(150) NOT NULL,
    Email NVARCHAR(150) NOT NULL UNIQUE,
    PasswordHash NVARCHAR(255) NOT NULL,
    Rol NVARCHAR(50) DEFAULT 'Administrador',
    FechaRegistro DATETIME DEFAULT GETDATE(),
    EstaActivo BIT DEFAULT 1
);
GO

CREATE TABLE Mascotas (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Codigo NVARCHAR(20) UNIQUE NOT NULL,
    Nombre NVARCHAR(100) NOT NULL,
    Especie NVARCHAR(50) NOT NULL,
    Raza NVARCHAR(100),
    Edad INT,
    EstadoSalud NVARCHAR(100) NOT NULL,
    FotoUrl NVARCHAR(255),
    FechaIngreso DATETIME DEFAULT GETDATE(),
    UsuarioRegistroId INT NOT NULL,
    Estado NVARCHAR(20) DEFAULT 'EnAlbergue',
    FOREIGN KEY (UsuarioRegistroId) REFERENCES Usuarios(Id)
);
GO

CREATE TABLE HistorialesMedicos (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    MascotaId INT NOT NULL,
    Fecha DATETIME DEFAULT GETDATE(),
    Diagnostico NVARCHAR(255),
    Tratamiento NVARCHAR(255),
    ProximaRevision DATETIME,
    Notas NVARCHAR(255),
    FOREIGN KEY (MascotaId) REFERENCES Mascotas(Id)
);
GO

CREATE TABLE Adopciones (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    MascotaId INT NOT NULL,
    NombrePostulante NVARCHAR(150),
    EmailPostulante NVARCHAR(150),
    Telefono NVARCHAR(50),
    Direccion NVARCHAR(150),
    FechaSolicitud DATETIME DEFAULT GETDATE(),
    Estado NVARCHAR(20) DEFAULT 'Pendiente',
    UsuarioGestorId INT NULL,
    FOREIGN KEY (MascotaId) REFERENCES Mascotas(Id),
    FOREIGN KEY (UsuarioGestorId) REFERENCES Usuarios(Id)
);
GO

CREATE TABLE Voluntarios (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(150),
    Telefono NVARCHAR(50),
    Email NVARCHAR(100),
    Rol NVARCHAR(50),
    Turno NVARCHAR(50),
    Activo BIT DEFAULT 1
);
GO

CREATE TABLE Jaulas (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Codigo NVARCHAR(20),
    Especie NVARCHAR(50),
    Tamano NVARCHAR(50),
    Ocupada BIT DEFAULT 0,
    MascotaId INT NULL,
    FechaAsignacion DATETIME,
    FOREIGN KEY (MascotaId) REFERENCES Mascotas(Id)
);
GO

CREATE TABLE Donaciones (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    DonanteNombre NVARCHAR(150),
    DonanteEmail NVARCHAR(150),
    Tipo NVARCHAR(50) DEFAULT 'Economica',
    Fecha DATETIME DEFAULT GETDATE(),
    Monto DECIMAL(18,2) DEFAULT 0,
    Detalle NVARCHAR(255),
    UsuarioRegistroId INT NULL,
    FOREIGN KEY (UsuarioRegistroId) REFERENCES Usuarios(Id)
);
GO

CREATE TABLE Gastos (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Concepto NVARCHAR(150),
    Fecha DATETIME DEFAULT GETDATE(),
    Monto DECIMAL(18,2),
    UsuarioRegistroId INT NULL,
    FOREIGN KEY (UsuarioRegistroId) REFERENCES Usuarios(Id)
);
GO

CREATE TABLE Alertas (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Titulo NVARCHAR(100),
    Mensaje NVARCHAR(255),
    Tipo NVARCHAR(50) DEFAULT 'General',
    Fecha DATETIME DEFAULT GETDATE(),
    Leida BIT DEFAULT 0
);
GO

CREATE TABLE CodigosRecuperacion (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    UsuarioId INT NOT NULL,
    Codigo NVARCHAR(10),
    ExpiraEn DATETIME,
    Usado BIT DEFAULT 0,
    FOREIGN KEY (UsuarioId) REFERENCES Usuarios(Id)
);
GO

-- =========================
-- DATOS DE EJEMPLO (SEED)
-- =========================

-- USUARIOS
INSERT INTO Usuarios (NombreCompleto, Email, PasswordHash, Rol)
VALUES
('Rosmery Quispe', 'lpze.rosmery.quispe.ma@unifranz.edu.bo', '12345', 'Administrador'),
('Karen Alvarez', 'karen@genesis.com', '12345', 'Veterinario'),
('José Tapia', 'jose@genesis.com', '12345', 'Cuidador');
GO

-- MASCOTAS
INSERT INTO Mascotas (Codigo, Nombre, Especie, Raza, Edad, EstadoSalud, UsuarioRegistroId)
VALUES
('M-0001', 'Luna', 'Perro', 'Labrador', 2, 'Sano', 1),
('M-0002', 'Tom', 'Gato', 'Siames', 3, 'Vacunado', 1),
('M-0003', 'Rocky', 'Perro', 'Pastor Alemán', 4, 'Tratamiento de piel', 2),
('M-0004', 'Kira', 'Gato', 'Angora', 1, 'Sano', 3),
('M-0005', 'Rex', 'Perro', 'Pitbull', 5, 'En recuperación', 1),
('M-0006', 'Nala', 'Gato', 'Común Europeo', 2, 'Sano', 1),
('M-0007', 'Chester', 'Perro', 'Beagle', 3, 'Sano', 2),
('M-0008', 'Milo', 'Gato', 'Persa', 2, 'Vacunado', 1),
('M-0009', 'Coco', 'Perro', 'Golden Retriever', 1, 'Sano', 3),
('M-0010', 'Toby', 'Perro', 'Bulldog', 2, 'Sano', 2);
GO

-- HISTORIALES MÉDICOS
INSERT INTO HistorialesMedicos (MascotaId, Diagnostico, Tratamiento, ProximaRevision)
VALUES
(1, 'Vacuna Antirrábica', 'Aplicada', '2026-01-15'),
(2, 'Desparasitación', 'Completa', '2025-12-20'),
(3, 'Dermatitis', 'Pomada tópica', '2025-12-10'),
(4, 'Control general', 'Sin tratamiento', '2026-02-05'),
(5, 'Fractura leve', 'Vendaje y reposo', '2025-12-30');
GO

-- JAULAS
INSERT INTO Jaulas (Codigo, Especie, Tamano, Ocupada)
VALUES
('J-01', 'Perro', 'Grande', 1),
('J-02', 'Perro', 'Mediano', 1),
('J-03', 'Perro', 'Pequeño', 0),
('J-04', 'Gato', 'Pequeño', 1),
('J-05', 'Gato', 'Mediano', 0);
GO

-- VOLUNTARIOS
INSERT INTO Voluntarios (Nombre, Telefono, Email, Rol, Turno)
VALUES
('Camila Pérez', '70100001', 'camila@genesis.com', 'Veterinario', 'Mañana'),
('Luis García', '70100002', 'luis@genesis.com', 'Cuidador', 'Tarde'),
('María López', '70100003', 'maria@genesis.com', 'Cuidador', 'Noche'),
('Carlos Sánchez', '70100004', 'carlos@genesis.com', 'Veterinario', 'Mañana'),
('Elena Rojas', '70100005', 'elena@genesis.com', 'Asistente', 'Tarde');
GO

-- ADOPCIONES
INSERT INTO Adopciones (MascotaId, NombrePostulante, EmailPostulante, Telefono, Direccion, Estado)
VALUES
(1, 'Juan Pérez', 'juanperez@gmail.com', '71111111', 'Zona Sopocachi', 'Aprobada'),
(2, 'Andrea Flores', 'andreaf@gmail.com', '72222222', 'Zona Sur', 'Pendiente'),
(3, 'Pedro Ramírez', 'pedror@gmail.com', '73333333', 'Zona Villa Fátima', 'Rechazada'),
(4, 'Luis Fernández', 'luisf@gmail.com', '74444444', 'Zona Miraflores', 'Aprobada'),
(5, 'Sandra Vargas', 'sandra@gmail.com', '75555555', 'Zona Obrajes', 'Pendiente');
GO

-- DONACIONES
INSERT INTO Donaciones (DonanteNombre, DonanteEmail, Tipo, Monto, Detalle, UsuarioRegistroId)
VALUES
('Empresa PetCare', 'donaciones@petcare.com', 'Economica', 1500, 'Donación mensual', 1),
('Luis García', 'luisg@gmail.com', 'Especie', 0, '5 sacos de alimento', 2),
('María López', 'marial@gmail.com', 'Economica', 800, 'Apoyo veterinario', 1),
('Anónimo', NULL, 'Economica', 250, 'Donación voluntaria', 3),
('Supermercado Fido', 'contacto@fido.com', 'Especie', 0, 'Medicamentos', 2);
GO

-- GASTOS
INSERT INTO Gastos (Concepto, Monto, UsuarioRegistroId)
VALUES
('Compra de vacunas', 300, 2),
('Reparación de jaulas', 450, 1),
('Pago veterinario externo', 600, 3),
('Medicamentos varios', 200, 2),
('Limpieza general', 150, 1);
GO

-- ALERTAS
INSERT INTO Alertas (Titulo, Mensaje, Tipo)
VALUES
('Vacuna pendiente', 'La mascota M-0001 debe recibir refuerzo antirrábico.', 'Medica'),
('Jaula disponible', 'La jaula J-03 está libre para uso.', 'General'),
('Saldo positivo', 'Se registraron donaciones mayores a los gastos este mes.', 'Financiera'),
('Adopción aprobada', 'Luna ha sido adoptada por Juan Pérez.', 'Adopcion'),
('Capacidad del albergue', 'Solo quedan 2 jaulas disponibles.', 'General');
GO

-- CÓDIGOS DE RECUPERACIÓN
INSERT INTO CodigosRecuperacion (UsuarioId, Codigo, ExpiraEn, Usado)
VALUES
(1, '123456', DATEADD(HOUR, 1, GETDATE()), 0),
(2, '789012', DATEADD(HOUR, 1, GETDATE()), 0);
GO
