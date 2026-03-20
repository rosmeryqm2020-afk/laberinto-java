using AlbergueGenesis.Api.Models;
using Microsoft.EntityFrameworkCore;

namespace AlbergueGenesis.Api.Data
{
    public class GenesisContext : DbContext
    {
        public GenesisContext(DbContextOptions<GenesisContext> options) : base(options)
        {
        }

        public DbSet<Usuario> Usuarios => Set<Usuario>();
        public DbSet<Mascota> Mascotas => Set<Mascota>();
        public DbSet<HistorialMedico> HistorialesMedicos => Set<HistorialMedico>();
        public DbSet<Adopcion> Adopciones => Set<Adopcion>();
        public DbSet<Voluntario> Voluntarios => Set<Voluntario>();
        public DbSet<Jaula> Jaulas => Set<Jaula>();
        public DbSet<Donacion> Donaciones => Set<Donacion>();
        public DbSet<Gasto> Gastos => Set<Gasto>();
        public DbSet<Alerta> Alertas => Set<Alerta>();
        public DbSet<CodigoRecuperacion> CodigosRecuperacion => Set<CodigoRecuperacion>();

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            base.OnModelCreating(modelBuilder);

            modelBuilder.Entity<Usuario>()
                .HasIndex(u => u.Email)
                .IsUnique();

            modelBuilder.Entity<Mascota>()
                .HasIndex(m => m.Codigo)
                .IsUnique();

            modelBuilder.Entity<Mascota>()
                .Property(m => m.Estado)
                .HasMaxLength(20);

            modelBuilder.Entity<Adopcion>()
                .Property(a => a.Estado)
                .HasMaxLength(20);

            modelBuilder.Entity<Donacion>()
                .Property(d => d.Monto)
                .HasColumnType("decimal(18,2)");

            modelBuilder.Entity<Gasto>()
                .Property(g => g.Monto)
                .HasColumnType("decimal(18,2)");
        }
    }
}
