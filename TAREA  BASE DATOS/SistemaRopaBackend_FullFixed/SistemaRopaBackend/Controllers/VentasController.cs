using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using SistemaRopaBackend.Data;
using SistemaRopaBackend.Models;

namespace SistemaRopaBackend.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class VentasController : ControllerBase
    {
        private readonly SistemaRopaContext _context;

        public VentasController(SistemaRopaContext context)
        {
            _context = context;
        }

        // POST: api/Ventas

        [HttpPost]
        public async Task<ActionResult<Venta>> PostVenta(Venta venta)
        {
            // Agregar la venta a la base de datos (cabecera)
            _context.Ventas.Add(venta);
            await _context.SaveChangesAsync();

            // Registrar el detalle de la venta (productos vendidos)
            foreach (var detalle in venta.VentaDetalles)
            {
                detalle.VentaID = venta.VentaID;  // Asocia cada detalle a la venta recién creada
                _context.VentaDetalles.Add(detalle);  // Agrega cada detalle a la base de datos
            }

            // Guardar los detalles en la base de datos
            await _context.SaveChangesAsync();

            return CreatedAtAction(nameof(PostVenta), new { id = venta.VentaID }, venta);
        }

    }
}
