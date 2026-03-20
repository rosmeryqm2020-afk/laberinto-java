namespace AlbergueGenesis.Api.Models
{
    public class Donacion
    {
        public int Id { get; set; }
        public string DonanteNombre { get; set; } = string.Empty;
        public string? DonanteEmail { get; set; }

        public string Tipo { get; set; } = "Economica";
        public DateTime Fecha { get; set; } = DateTime.Now;
        public decimal Monto { get; set; }
        public string? Detalle { get; set; }

        public int? UsuarioRegistroId { get; set; }
        public Usuario? UsuarioRegistro { get; set; }
    }
}
