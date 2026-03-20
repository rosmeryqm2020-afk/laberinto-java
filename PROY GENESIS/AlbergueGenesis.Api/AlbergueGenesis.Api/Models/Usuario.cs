namespace AlbergueGenesis.Api.Models
{
    public class Usuario
    {
        public int Id { get; set; }
        public string NombreCompleto { get; set; } = string.Empty;
        public string Email { get; set; } = string.Empty;
        public string PasswordHash { get; set; } = string.Empty;
        public string Rol { get; set; } = "Administrador";
        public DateTime FechaRegistro { get; set; } = DateTime.Now;
        public bool EstaActivo { get; set; } = true;

        public ICollection<Adopcion> Adopciones { get; set; } = new List<Adopcion>();
        public ICollection<Donacion> DonacionesRegistradas { get; set; } = new List<Donacion>();
    }
}
