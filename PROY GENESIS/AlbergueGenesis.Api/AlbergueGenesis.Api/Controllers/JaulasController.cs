using AlbergueGenesis.Api.Data;
using AlbergueGenesis.Api.Models;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace AlbergueGenesis.Api.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class JaulasController : ControllerBase
    {
        private readonly GenesisContext _context;
        public JaulasController(GenesisContext context) => _context = context;

        [HttpGet]
        public async Task<IEnumerable<Jaula>> Get() =>
            await _context.Jaulas.Include(j => j.Mascota).ToListAsync();

        [HttpPost]
        public async Task<IActionResult> Crear(Jaula jaula)
        {
            _context.Jaulas.Add(jaula);
            await _context.SaveChangesAsync();
            return Ok("Jaula registrada.");
        }
    }
}
