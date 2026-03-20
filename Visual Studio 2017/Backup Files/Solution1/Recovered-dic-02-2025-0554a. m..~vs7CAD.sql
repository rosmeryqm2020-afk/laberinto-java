---------------------------------------------------------
-- BITÁCORA DE DESARROLLO - SISTEMA TIENDA DE ROPA
-- Base de datos: BBDDtienda
---------------------------------------------------------

USE BBDDtienda;
GO

---------------------------------------------------------
-- 1) CREACIÓN DE LA TABLA DE BITÁCORA
---------------------------------------------------------

IF OBJECT_ID('dbo.BitacoraDesarrollo', 'U') IS NOT NULL
BEGIN
    DROP TABLE dbo.BitacoraDesarrollo;
END
GO

CREATE TABLE dbo.BitacoraDesarrollo (
    IdBitacora      INT IDENTITY(1,1) PRIMARY KEY,
    FechaHora       DATETIME       NOT NULL,
    Modulo          VARCHAR(50)    NOT NULL,   -- Backend / Frontend / BaseDatos
    Componente      VARCHAR(100)   NOT NULL,   -- Ej: API Login, Productos, Clientes
    Accion          VARCHAR(100)   NOT NULL,   -- Configuración / Implementación / Corrección
    Detalle         NVARCHAR(500)  NOT NULL,   -- Descripción de lo que hiciste
    UsuarioRegistro NVARCHAR(100)  NULL,       -- Tu nombre o usuario
    Observaciones   NVARCHAR(500)  NULL        -- Problemas, soluciones, notas
);
GO

---------------------------------------------------------
-- 2) REGISTROS DE BITÁCORA (BACKEND + FRONTEND + BD)
---------------------------------------------------------

INSERT INTO dbo.BitacoraDesarrollo
(FechaHora, Modulo, Componente, Accion, Detalle, UsuarioRegistro, Observaciones)
VALUES
-- 1. Creación BD y tablas
('2025-11-27 10:00', 'BaseDatos', 'BBDDtienda', 'Creación BD',
 N'Se ejecuta el script SQL para crear la base de datos BBDDtienda con las tablas Productos, Clientes, Usuarios y Ventas.',
 N'Nataly', N'Se verifica que las tablas se crean correctamente en SQL Server.'
),

-- 2. Configuración de cadena de conexión en el backend
('2025-11-27 11:00', 'Backend', 'appsettings.json', 'Configuración',
 N'Se configura la cadena de conexión en appsettings.json apuntando a DESKTOP-EOG9M7N\\SQLEXPRESS y la base de datos BBDDtienda.',
 N'Nataly', N'Primera conexión correcta entre la API y la base de datos.'
),

-- 3. Corrección de error de puerto al iniciar la API
('2025-11-27 12:00', 'Backend', 'launchSettings.json', 'Corrección error',
 N'Se corrige el error de puerto ocupado al iniciar la API, dejando solo la URL http://localhost:5176 en el perfil http.',
 N'Nataly', N'Desaparece el error "Failed to bind to address" y la API corre normal.'
),

-- 4. Prueba de endpoints en Swagger
('2025-11-28 09:30', 'Backend', 'Swagger / Controladores', 'Pruebas',
 N'Se prueban los endpoints de Productos, Clientes, Ventas y Login desde Swagger, verificando respuestas correctas y acceso a la base de datos.',
 N'Nataly', N'Se confirman operaciones CRUD básicas funcionando.'
),

-- 5. Implementación del login desde el frontend
('2025-11-28 15:00', 'Frontend', 'index.html + app.js', 'Implementación',
 N'Se implementa el formulario de login en index.html, conectado al endpoint POST /api/Login usando fetch desde app.js.',
 N'Nataly', N'Si las credenciales son correctas, se guarda usuario/rol en localStorage y se redirige a productos.html.'
),

-- 6. Conexión del módulo de productos al backend
('2025-11-29 10:00', 'Frontend', 'productos.html + app.js', 'Implementación CRUD',
 N'Se conecta productos.html al endpoint /api/Productos. Se implementan las funciones para listar, agregar, editar y eliminar productos desde el frontend.',
 N'Nataly', N'Se reemplazan datos estáticos por datos reales de la base de datos.'
),

-- 7. Conexión del módulo de clientes al backend
('2025-11-29 12:00', 'Frontend', 'clientes.html + app.js', 'Implementación CRUD',
 N'Se conecta clientes.html al endpoint /api/Clientes. Se implementa la carga de la tabla y las operaciones para registrar, actualizar y eliminar clientes.',
 N'Nataly', N'Se valida el formato de fecha y el total de compras.'
),

-- 8. Exportación a Excel y filtros en el frontend
('2025-11-29 16:00', 'Frontend', 'productos.html / clientes.html', 'Mejora funcional',
 N'Se agrega la librería SheetJS (xlsx) para exportar productos y clientes a archivos Excel. Se implementan buscador y filtros por categoría y estado de stock en productos.',
 N'Nataly', N'Se mejora la experiencia de usuario sin modificar el backend.'
);
GO

---------------------------------------------------------
-- 3) CONSULTA RÁPIDA PARA VER LA BITÁCORA
---------------------------------------------------------

SELECT *
FROM dbo.BitacoraDesarrollo
ORDER BY FechaHora;
GO
