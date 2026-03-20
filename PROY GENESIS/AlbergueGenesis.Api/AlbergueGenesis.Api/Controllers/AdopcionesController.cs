using AlbergueGenesis.Api.Data;
using AlbergueGenesis.Api.Models;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace AlbergueGenesis.Api.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class AdopcionesController : ControllerBase
    {
        private readonly GenesisContext _context;

        public AdopcionesController(GenesisContext context)
        {
            _context = context;
        }

        [HttpGet]
        public async Task<ActionResult<IEnumerable<Adopcion>>> GetAdopciones()
        {
            return await _context.Adopciones
                .Include(a => a.Mascota)
                .ToListAsync();
        }

        [HttpPost]
        public async Task<IActionResult> NuevaSolicitud([FromBody] Adopcion adopcion)
        {
            var mascota = await _context.Mascotas.FindAsync(adopcion.MascotaId);
            if (mascota == null) return BadRequest("Mascota no encontrada.");

            if (mascota.Estado == "Adoptada")
                return BadRequest("La mascota ya está en estado ADOPTADA.");

            var inicioMes = new DateTime(DateTime.Now.Year, DateTime.Now.Month, 1);
            var finMes = inicioMes.AddMonths(1);

            var aprobadasEsteMes = await _context.Adopciones
                .CountAsync(a => a.EmailPostulante == adopcion.EmailPostulante &&
                                 a.Estado == "Aprobada" &&
                                 a.FechaSolicitud >= inicioMes &&
                                 a.FechaSolicitud < finMes);

            if (aprobadasEsteMes >= 2)
                return BadRequest("La persona ya ha adoptado 2 mascotas este mes.");

            adopcion.Estado = "Pendiente";
            adopcion.FechaSolicitud = DateTime.Now;

            _context.Adopciones.Add(adopcion);
            await _context.SaveChangesAsync();

            return Ok("SOLICITUD ENVIADA CORRECTAMENTE");
        }

        [HttpPut("{id}/estado")]
        public async Task<IActionResult> CambiarEstado(int id, [FromBody] string nuevoEstado)
        {
            var adopcion = await _context.Adopciones
                .Include(a => a.Mascota)
                .FirstOrDefaultAsync(a => a.Id == id);

            if (adopcion == null) return NotFound();

            adopcion.Estado = nuevoEstado;

            if (nuevoEstado == "Aprobada" && adopcion.Mascota != null)
                adopcion.Mascota.Estado = "Adoptada";

            await _context.SaveChangesAsync();
            return NoContent();
        }
    }
}
