SELECT MAX(IdCarrera) AS MaxIdCarrera
FROM dbo.Carreras;

DBCC CHECKIDENT ('dbo.Carreras', RESEED, 33);  -- Ajusta el número de acuerdo al máximo encontrado
