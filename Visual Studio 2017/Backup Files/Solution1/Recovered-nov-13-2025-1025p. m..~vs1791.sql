EXEC sp_help 'dbo.Horarios';

DBCC CHECKIDENT ('dbo.Horarios', RESEED, 0);
