using AlbergueGenesis.Api.Data;
using AlbergueGenesis.Api.Models;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace AlbergueGenesis.Api.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class VoluntariosController : ControllerBase
    {
        private readonly GenesisContext _context;
        public VoluntariosController(GenesisContext context) => _context = context;

        [HttpGet]
        public async Task<IEnumerable<Voluntario>> Get() =>
            await _context.Voluntarios.ToListAsync();

        [HttpPost]
        public async Task<IActionResult> Crear(Voluntario voluntario)
        {
            _context.Voluntarios.Add(voluntario);
            await _context.SaveChangesAsync();
            return Ok("Voluntario registrado.");
        }
    }
}
