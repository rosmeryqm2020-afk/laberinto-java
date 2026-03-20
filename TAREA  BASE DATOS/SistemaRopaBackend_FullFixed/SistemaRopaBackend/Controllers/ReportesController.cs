using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using SistemaRopaBackend.Data;
using SistemaRopaBackend.Models;

namespace SistemaRopaBackend.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class ReportesController : ControllerBase
    {
        private readonly SistemaRopaContext _context;

        public ReportesController(SistemaRopaContext context)
        {
            _context = context;
        }

        // GET: api/Reportes/ventas
        [HttpGet("ventas")]
        public async Task<ActionResult<IEnumerable<Venta>>> GetVentasPorFecha(DateTime? fechaInicio, DateTime? fechaFin)
        {
            var ventas = _context.Ventas.AsQueryable();

            if (fechaInicio.HasValue)
                ventas = ventas.Where(v => v.Fecha >= fechaInicio.Value);

            if (fechaFin.HasValue)
                ventas = ventas.Where(v => v.Fecha <= fechaFin.Value);

            return await ventas.Include(v => v.Cliente).ToListAsync();
        }
    }
}
