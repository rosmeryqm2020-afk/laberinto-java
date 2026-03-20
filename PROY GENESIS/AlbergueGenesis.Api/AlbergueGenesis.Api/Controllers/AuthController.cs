using AlbergueGenesis.Api.Data;
using AlbergueGenesis.Api.Models;
using AlbergueGenesis.Api.Services;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace AlbergueGenesis.Api.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class AuthController : ControllerBase
    {
        private readonly GenesisContext _context;
        private readonly IEmailService _emailService;

        public AuthController(GenesisContext context, IEmailService emailService)
        {
            _context = context;
            _emailService = emailService;
        }

        [HttpPost("register")]
        public async Task<IActionResult> Registrar(Usuario usuario)
        {
            if (await _context.Usuarios.AnyAsync(u => u.Email == usuario.Email))
                return BadRequest("El correo ya está registrado.");

            usuario.FechaRegistro = DateTime.Now;
            _context.Usuarios.Add(usuario);
            await _context.SaveChangesAsync();

            return Ok(new { mensaje = "Usuario registrado correctamente" });
        }

        [HttpPost("login")]
        public async Task<IActionResult> Login([FromBody] LoginDto dto)
        {
            var usuario = await _context.Usuarios
                .FirstOrDefaultAsync(u => u.Email == dto.Email && u.EstaActivo);

            if (usuario == null || usuario.PasswordHash != dto.Password)
                return Unauthorized("Credenciales incorrectas.");

            return Ok(new
            {
                mensaje = "Login correcto",
                usuario.Id,
                usuario.NombreCompleto,
                usuario.Email,
                usuario.Rol
            });
        }

        [HttpPost("send-code")]
        public async Task<IActionResult> EnviarCodigo([FromBody] SendCodeDto dto)
        {
            var usuario = await _context.Usuarios
                .FirstOrDefaultAsync(u => u.Email == dto.Email);

            if (usuario == null)
                return NotFound("No existe un usuario con ese correo.");

            var codigo = new Random().Next(100000, 999999).ToString();

            var registro = new CodigoRecuperacion
            {
                UsuarioId = usuario.Id,
                Codigo = codigo,
                ExpiraEn = DateTime.Now.AddMinutes(10)
            };

            _context.CodigosRecuperacion.Add(registro);
            await _context.SaveChangesAsync();

            string cuerpo = $"<h1>Sistema Génesis</h1><p>Tu código de verificación es: <strong>{codigo}</strong></p>";
            await _emailService.EnviarCorreoAsync(usuario.Email, "Código de verificación", cuerpo);

            return Ok("Código enviado al correo.");
        }

        [HttpPost("reset-password")]
        public async Task<IActionResult> ResetPassword([FromBody] ResetPasswordDto dto)
        {
            var registro = await _context.CodigosRecuperacion
                .Include(c => c.Usuario)
                .Where(c => c.Codigo == dto.Codigo && !c.Usado)
                .OrderByDescending(c => c.ExpiraEn)
                .FirstOrDefaultAsync();

            if (registro == null || registro.ExpiraEn < DateTime.Now)
                return BadRequest("Código inválido o expirado.");

            registro.Usado = true;
            if (registro.Usuario != null)
            {
                registro.Usuario.PasswordHash = dto.NuevaPassword;
            }

            await _context.SaveChangesAsync();
            return Ok("Contraseña actualizada correctamente.");
        }
    }

    public class LoginDto
    {
        public string Email { get; set; } = string.Empty;
        public string Password { get; set; } = string.Empty;
    }

    public class SendCodeDto
    {
        public string Email { get; set; } = string.Empty;
    }

    public class ResetPasswordDto
    {
        public string Codigo { get; set; } = string.Empty;
        public string NuevaPassword { get; set; } = string.Empty;
    }
}
