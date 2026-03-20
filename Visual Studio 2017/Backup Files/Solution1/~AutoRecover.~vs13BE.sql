-- Script ejemplo para crear tablas en SQL Server (ajusta nombres)
CREATE DATABASE CoreLoginDB;
GO
USE CoreLoginDB;
GO
CREATE TABLE Usuarios (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    NombreUsuario NVARCHAR(50) NOT NULL UNIQUE,
    ContrasenaHash NVARCHAR(200) NOT NULL,
    Nombre NVARCHAR(100),
    Email NVARCHAR(100),
    Rol NVARCHAR(50),
    Fotografia NVARCHAR(255),
    FechaCreacion DATETIME DEFAULT GETDATE()
);
CREATE TABLE OtpCodes (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    UsuarioId INT NOT NULL FOREIGN KEY REFERENCES Usuarios(Id) ON DELETE CASCADE,
    Codigo NVARCHAR(10) NOT NULL,
    ExpiraEn DATETIME NOT NULL,
    Usado BIT DEFAULT 0
);
