using AlbergueGenesis.Api.Data;
using AlbergueGenesis.Api.Models;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace AlbergueGenesis.Api.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class DonacionesController : ControllerBase
    {
        private readonly GenesisContext _context;

        public DonacionesController(GenesisContext context)
        {
            _context = context;
        }

        [HttpGet]
        public async Task<ActionResult<IEnumerable<Donacion>>> GetDonaciones()
        {
            return await _context.Donaciones.ToListAsync();
        }

        [HttpPost]
        public async Task<IActionResult> RegistrarDonacion([FromBody] Donacion donacion)
        {
            if (string.IsNullOrWhiteSpace(donacion.DonanteNombre))
                return BadRequest("El nombre del donante es obligatorio.");

            donacion.Fecha = DateTime.Now;
            _context.Donaciones.Add(donacion);
            await _context.SaveChangesAsync();

            return Ok("Donación registrada.");
        }

        [HttpGet("resumen-mensual")]
        public async Task<IActionResult> ResumenMensual(int year, int month)
        {
            var inicio = new DateTime(year, month, 1);
            var fin = inicio.AddMonths(1);

            var ingresos = await _context.Donaciones
                .Where(d => d.Fecha >= inicio && d.Fecha < fin)
                .SumAsync(d => d.Monto);

            var egresos = await _context.Gastos
                .Where(g => g.Fecha >= inicio && g.Fecha < fin)
                .SumAsync(g => g.Monto);

            return Ok(new
            {
                Ingresos = ingresos,
                Egresos = egresos,
                Balance = ingresos - egresos
            });
        }
    }
}
