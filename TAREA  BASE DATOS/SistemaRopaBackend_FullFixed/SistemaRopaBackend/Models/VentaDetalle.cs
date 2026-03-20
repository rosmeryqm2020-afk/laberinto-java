namespace SistemaRopaBackend.Models
{
    public class VentaDetalle
    {
        public int VentaDetalleID { get; set; }
        public int VentaID { get; set; }
        public int ProductoID { get; set; }
        public int Cantidad { get; set; }
        public decimal PrecioUnitario { get; set; }

        public Venta Venta { get; set; }
        public Producto Producto { get; set; }
    }
}
