using Microsoft.EntityFrameworkCore;
using Microsoft.OpenApi.Models;
using SistemaRopaBackend.Data;

var builder = WebApplication.CreateBuilder(args);

// ============================================
//  REGISTRO DEL DbContext (EF Core)
// ============================================
builder.Services.AddDbContext<SistemaRopaContext>(options =>
    options.UseSqlServer(builder.Configuration.GetConnectionString("SistemaRopaDb"))
);

// ============================================
//  Agregar servicios de controladores
// ============================================
builder.Services.AddControllers();

// ============================================
//  Configuración de Swagger
// ============================================
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen(c =>
{
    c.SwaggerDoc("v1", new OpenApiInfo
    {
        Title = "SistemaRopaBackend API",
        Version = "v1"
    });
});

// ============================================
//  Construir la aplicación
// ============================================
var app = builder.Build();

// ============================================
//  Pipeline HTTP
// ============================================
if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI(c =>
    {
        c.SwaggerEndpoint("/swagger/v1/swagger.json", "SistemaRopaBackend API V1");
        c.RoutePrefix = "swagger";  // Acceso en /swagger
    });
}

app.UseHttpsRedirection();

app.MapControllers();

app.Run();
