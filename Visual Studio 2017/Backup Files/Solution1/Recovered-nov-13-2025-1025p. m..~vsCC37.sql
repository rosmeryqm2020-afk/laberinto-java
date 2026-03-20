SELECT MAX(IdCarrera) AS MaxIdCarrera
FROM dbo.Carreras;
DBCC CHECKIDENT ('dbo.Carreras', RESEED, 11);  -- Ajusta el número de acuerdo al máximo encontrado
INSERT INTO dbo.Carreras (NombreCarrera, Facultad)
VALUES
('Derecho', 'Ciencias Jurídicas y Sociales'),
('Psicología', 'Ciencias Jurídicas y Sociales'),
('Periodismo', 'Ciencias Jurídicas y Sociales'),
('Administración de Empresas', 'Ciencias Económicas y Empresariales'),
('Contaduría Pública', 'Ciencias Económicas y Empresariales'),
('Administración de Hotelería y Turismo', 'Ciencias Económicas y Empresariales'),
('Arquitectura', 'Diseño y Tecnologías Crossmedia'),
('Diseño Gráfico y Producción Cross Media', 'Diseño y Tecnologías Crossmedia'),
('Medicina', 'Ciencias de la Salud'),
('Odontología', 'Ciencias de la Salud'),
('Enfermería', 'Ciencias de la Salud'),
('Bioquímica y Farmacia', 'Ciencias de la Salud');

