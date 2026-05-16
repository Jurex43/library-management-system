using LibraryManagementSystem.Features.Data.Enums;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace LibraryManagementSystem.Features.Data.Models
{
    public class Borrow
    {
        [Key]
        public int Id { get; set; }

        [Required]
        public int BookId { get; set; }

        [ForeignKey("BookId")]
        public Book? Book { get; set; }

        [Required]
        public int MemberId { get; set; }

        [ForeignKey("MemberId")]
        public User? Member { get; set; }

        [Required]
        public BorrowStatus Status { get; set; }

        public DateTime BorrowDate { get; set; }

        public DateTime DueDate { get; set; }

        public DateTime? ReturnDate { get; set; }

        public DateTime? RequestDate { get; set; }

        public DateTime? ApprovedDate { get; set; }

        public string? Notes { get; set; }

        public bool IsRenewed { get; set; }

        public int RenewCount { get; set; }

        public DateTime CreatedAt { get; set; } = DateTime.Now;

        public DateTime UpdatedAt { get; set; } = DateTime.Now;
    }
}
