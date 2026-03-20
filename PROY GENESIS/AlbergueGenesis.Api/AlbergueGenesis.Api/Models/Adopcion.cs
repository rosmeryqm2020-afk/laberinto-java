namespace AlbergueGenesis.Api.Models
{
    public class Adopcion
    {
        public int Id { get; set; }

        public int MascotaId { get; set; }
        public Mascota? Mascota { get; set; }

        public string NombrePostulante { get; set; } = string.Empty;
        public string EmailPostulante { get; set; } = string.Empty;
        public string Telefono { get; set; } = string.Empty;
        public string Direccion { get; set; } = string.Empty;

        public DateTime FechaSolicitud { get; set; } = DateTime.Now;
        public string Estado { get; set; } = "Pendiente";

        public int? UsuarioGestorId { get; set; }
        public Usuario? UsuarioGestor { get; set; }
    }
}
