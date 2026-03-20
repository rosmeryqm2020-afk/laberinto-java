using AlbergueGenesis.Api.Data;
using AlbergueGenesis.Api.Models;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace AlbergueGenesis.Api.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class AlertasController : ControllerBase
    {
        private readonly GenesisContext _context;
        public AlertasController(GenesisContext context) => _context = context;

        [HttpGet]
        public async Task<IEnumerable<Alerta>> Get() =>
            await _context.Alertas.OrderByDescending(a => a.Fecha).ToListAsync();

        [HttpPost]
        public async Task<IActionResult> Crear(Alerta alerta)
        {
            alerta.Fecha = DateTime.Now;
            _context.Alertas.Add(alerta);
            await _context.SaveChangesAsync();
            return Ok("Alerta registrada.");
        }
    }
}
