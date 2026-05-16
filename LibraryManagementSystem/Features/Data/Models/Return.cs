using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace LibraryManagementSystem.Features.Data.Models
{
    public class Return
    {
        [Key]
        public int Id { get; set; }

        [Required]
        public int BorrowId { get; set; }

        [ForeignKey("BorrowId")]
        public Borrow? Borrow { get; set; }

        [Required]
        public int BookId { get; set; }

        [ForeignKey("BookId")]
        public Book? Book { get; set; }

        [Required]
        public int MemberId { get; set; }

        [ForeignKey("MemberId")]
        public User? Member { get; set; }

        public DateTime ReturnDate { get; set; } = DateTime.Now;

        [MaxLength(500)]
        public string? Notes { get; set; }

        public DateTime CreatedAt { get; set; } = DateTime.Now;
    }
}
