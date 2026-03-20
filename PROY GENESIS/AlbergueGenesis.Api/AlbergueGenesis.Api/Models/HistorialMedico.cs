namespace AlbergueGenesis.Api.Models
{
    public class HistorialMedico
    {
        public int Id { get; set; }
        public int MascotaId { get; set; }
        public Mascota? Mascota { get; set; }

        public DateTime Fecha { get; set; } = DateTime.Now;
        public string Diagnostico { get; set; } = string.Empty;
        public string Tratamiento { get; set; } = string.Empty;
        public DateTime? ProximaRevision { get; set; }
        public string? Notas { get; set; }
    }
}
