using AlbergueGenesis.Api.Data;
using AlbergueGenesis.Api.Models;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace AlbergueGenesis.Api.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class HistorialMedicoController : ControllerBase
    {
        private readonly GenesisContext _context;
        public HistorialMedicoController(GenesisContext context) => _context = context;

        [HttpGet("{mascotaId}")]
        public async Task<ActionResult<IEnumerable<HistorialMedico>>> GetPorMascota(int mascotaId)
        {
            var registros = await _context.HistorialesMedicos
                .Where(h => h.MascotaId == mascotaId)
                .OrderByDescending(h => h.Fecha)
                .ToListAsync();

            return registros;
        }

        [HttpPost]
        public async Task<IActionResult> Crear(HistorialMedico registro)
        {
            registro.Fecha = DateTime.Now;
            _context.HistorialesMedicos.Add(registro);
            await _context.SaveChangesAsync();
            return Ok("Registro médico creado.");
        }
    }
}
