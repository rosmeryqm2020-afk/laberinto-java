namespace SistemaRopaBackend.Models
{
    public class Venta
    {
        public int VentaID { get; set; }
        public int ClienteID { get; set; }
        public DateTime Fecha { get; set; }
        public decimal Total { get; set; }

        public Cliente Cliente { get; set; }  // Relación con Cliente
        public List<VentaDetalle> VentaDetalles { get; set; } // Relación con VentaDetalle
    }
}
