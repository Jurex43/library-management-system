using System.ComponentModel.DataAnnotations;

namespace LibraryManagementSystem.Features.Data.Models
{
    public class Author
    {
        [Key]
        public int Id { get; set; }

        [Required]
        [MaxLength(255)]
        public string Name { get; set; } = string.Empty;

        [MaxLength(500)]
        public string? Biography { get; set; }

        [MaxLength(100)]
        public string? Nationality { get; set; }

        public DateTime? BirthDate { get; set; }

        public DateTime CreatedAt { get; set; } = DateTime.Now;

        public DateTime? UpdatedAt { get; set; }

        public ICollection<Book>? Books { get; set; }
    }
}
