using AlbergueGenesis.Api.Data;
using AlbergueGenesis.Api.Models;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace AlbergueGenesis.Api.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class MascotasController : ControllerBase
    {
        private readonly GenesisContext _context;

        public MascotasController(GenesisContext context)
        {
            _context = context;
        }

        [HttpGet]
        public async Task<ActionResult<IEnumerable<Mascota>>> GetMascotas()
        {
            return await _context.Mascotas
                .Include(m => m.HistorialMedico)
                .ToListAsync();
        }

        [HttpGet("{id}")]
        public async Task<ActionResult<Mascota>> GetMascota(int id)
        {
            var mascota = await _context.Mascotas
                .Include(m => m.HistorialMedico)
                .FirstOrDefaultAsync(m => m.Id == id);

            if (mascota == null) return NotFound();
            return mascota;
        }

        [HttpPost]
        public async Task<IActionResult> RegistrarMascota([FromBody] Mascota mascota)
        {
            if (string.IsNullOrWhiteSpace(mascota.Nombre) ||
                string.IsNullOrWhiteSpace(mascota.Especie) ||
                string.IsNullOrWhiteSpace(mascota.EstadoSalud))
            {
                return BadRequest("Nombre, Especie y Estado de Salud son obligatorios.");
            }

            var totalJaulas = await _context.Jaulas.CountAsync();
            var jaulasOcupadas = await _context.Jaulas.CountAsync(j => j.Ocupada);
            if (totalJaulas > 0 && jaulasOcupadas >= totalJaulas)
                return BadRequest("Capacidad máxima del albergue alcanzada.");

            if (string.IsNullOrWhiteSpace(mascota.Codigo))
            {
                var consecutivo = await _context.Mascotas.CountAsync() + 1;
                mascota.Codigo = $"M-{consecutivo:D4}";
            }

            mascota.FechaIngreso = DateTime.Now;
            mascota.Estado = "EnAlbergue";

            _context.Mascotas.Add(mascota);
            await _context.SaveChangesAsync();

            return Ok(new { mensaje = "MASCOTA REGISTRADA", mascota.Id, mascota.Codigo });
        }

        [HttpPut("{id}")]
        public async Task<IActionResult> ActualizarMascota(int id, [FromBody] Mascota mascota)
        {
            if (id != mascota.Id) return BadRequest("Id no coincide.");
            _context.Entry(mascota).State = EntityState.Modified;
            await _context.SaveChangesAsync();
            return NoContent();
        }

        [HttpDelete("{id}")]
        public async Task<IActionResult> EliminarMascota(int id)
        {
            var mascota = await _context.Mascotas.FindAsync(id);
            if (mascota == null) return NotFound();

            _context.Mascotas.Remove(mascota);
            await _context.SaveChangesAsync();
            return NoContent();
        }
    }
}
