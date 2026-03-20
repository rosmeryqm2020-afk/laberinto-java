namespace AlbergueGenesis.Api.Models
{
    public class Voluntario
    {
        public int Id { get; set; }
        public string Nombre { get; set; } = string.Empty;
        public string Telefono { get; set; } = string.Empty;
        public string Email { get; set; } = string.Empty;
        public string Rol { get; set; } = string.Empty;
        public string Turno { get; set; } = string.Empty;
        public bool Activo { get; set; } = true;
    }
}
