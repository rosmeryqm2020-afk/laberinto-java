namespace AlbergueGenesis.Api.Models
{
    public class Alerta
    {
        public int Id { get; set; }
        public string Titulo { get; set; } = string.Empty;
        public string Mensaje { get; set; } = string.Empty;
        public string Tipo { get; set; } = "General";
        public DateTime Fecha { get; set; } = DateTime.Now;
        public bool Leida { get; set; } = false;
    }
}
