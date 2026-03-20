namespace AlbergueGenesis.Api.Models
{
    public class Gasto
    {
        public int Id { get; set; }
        public string Concepto { get; set; } = string.Empty;
        public DateTime Fecha { get; set; } = DateTime.Now;
        public decimal Monto { get; set; }

        public int? UsuarioRegistroId { get; set; }
        public Usuario? UsuarioRegistro { get; set; }
    }
}
