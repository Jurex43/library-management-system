using Microsoft.EntityFrameworkCore;
using LibraryManagementSystem.Features.Data.Models;
using LibraryManagementSystem.Features.Data.Enums;

namespace LibraryManagementSystem.Features.Data
{
    public class AppDbContext : DbContext
    {
        public AppDbContext(DbContextOptions<AppDbContext> options) : base(options)
        {
        }

        public DbSet<User> Users { get; set; } = null!;
        public DbSet<Book> Books { get; set; } = null!;
        public DbSet<Borrow> Borrows { get; set; } = null!;

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            base.OnModelCreating(modelBuilder);

            // Configure table names explicitly
            modelBuilder.Entity<User>().ToTable("Users");
            modelBuilder.Entity<Book>().ToTable("Books");
            modelBuilder.Entity<Borrow>().ToTable("Borrows");

            // Configure User entity
            modelBuilder.Entity<User>(entity =>
            {
                entity.HasIndex(e => e.Username).IsUnique();
                entity.HasIndex(e => e.Email).IsUnique();
            });

            // Configure Book entity
            modelBuilder.Entity<Book>(entity =>
            {
                entity.HasIndex(e => e.ISBN).IsUnique();
            });

            // Configure Borrow entity relationships
            modelBuilder.Entity<Borrow>(entity =>
            {
                entity.HasOne(b => b.Book)
                    .WithMany()
                    .HasForeignKey(b => b.BookId)
                    .OnDelete(DeleteBehavior.Restrict);

                entity.HasOne(b => b.Member)
                    .WithMany()
                    .HasForeignKey(b => b.MemberId)
                    .OnDelete(DeleteBehavior.Restrict);
            });

            // Seed default users
            modelBuilder.Entity<User>().HasData(
                new User
                {
                    Id = 1,
                    FullName = "System Administrator",
                    Username = "admin",
                    Email = "admin@library.com",
                    PasswordHash = "$2a$11$NcB8EiPQO7KKrGAiQfx56.Ix3weAQfUyxE2a.kPcdkrz5Ei.A5TFq",
                    Role = UserRole.Admin,
                    IsActive = true,
                    CreatedAt = new DateTime(2024, 1, 1, 0, 0, 0, DateTimeKind.Utc)
                },
                new User
                {
                    Id = 2,
                    FullName = "Library Member",
                    Username = "member",
                    Email = "member@library.com",
                    PasswordHash = "$2a$11$uugB5Uu2AMbIT//iNHJoZe8sNLC906qlOvmKziAnmqWPHYFV8VpNi",
                    Role = UserRole.Member,
                    IsActive = true,
                    CreatedAt = new DateTime(2024, 1, 1, 0, 0, 0, DateTimeKind.Utc)
                }
            );
        }
    }
}
