namespace AlbergueGenesis.Api.Models
{
    public class Mascota
    {
        public int Id { get; set; }
        public string Codigo { get; set; } = string.Empty;
        public string Nombre { get; set; } = string.Empty;
        public string Especie { get; set; } = string.Empty;
        public string Raza { get; set; } = string.Empty;
        public int Edad { get; set; }
        public string EstadoSalud { get; set; } = string.Empty;
        public string? FotoUrl { get; set; }

        public DateTime FechaIngreso { get; set; } = DateTime.Now;
        public int UsuarioRegistroId { get; set; }
        public Usuario? UsuarioRegistro { get; set; }

        public string Estado { get; set; } = "EnAlbergue";

        public ICollection<HistorialMedico> HistorialMedico { get; set; } = new List<HistorialMedico>();
        public ICollection<Adopcion> Adopciones { get; set; } = new List<Adopcion>();
    }
}
