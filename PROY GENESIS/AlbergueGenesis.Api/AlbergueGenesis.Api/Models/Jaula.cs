namespace AlbergueGenesis.Api.Models
{
    public class Jaula
    {
        public int Id { get; set; }
        public string Codigo { get; set; } = string.Empty;
        public string Especie { get; set; } = string.Empty;
        public string Tamano { get; set; } = string.Empty;
        public bool Ocupada { get; set; } = false;

        public int? MascotaId { get; set; }
        public Mascota? Mascota { get; set; }

        public DateTime? FechaAsignacion { get; set; }
    }
}
