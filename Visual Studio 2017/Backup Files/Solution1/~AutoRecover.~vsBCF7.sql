CREATE DATABASE Tarea7DB;
GO
USE Tarea7DB;

CREATE TABLE Usuarios (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    NombreUsuario NVARCHAR(50) NOT NULL,
    Contrasena NVARCHAR(100) NOT NULL,
    Correo NVARCHAR(100) NOT NULL
);

-- Ejemplo de un usuario registrado:
INSERT INTO Usuarios (NombreUsuario, Contrasena, Correo)
VALUES ('Rosmery', '1234', 'rosmeryqm2020@gmail.com');
