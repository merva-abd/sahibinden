using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace SahibindenProject.Models
{
    public class Question
    {
        [Key]
        public int QuestionId { get; set; }

        [Required]
        public int AdId { get; set; }

        [Required]
        public int UserId { get; set; } // Buyer who asks

        [Required]
        [Column(TypeName = "ntext")]
        public string QuestionText { get; set; } = string.Empty;

        [Column(TypeName = "ntext")]
        public string? AnswerText { get; set; }

        public DateTime AskedDate { get; set; } = DateTime.Now;

        public DateTime? AnsweredDate { get; set; }

        public bool IsAnswered { get; set; } = false;

        // Navigation properties
        [ForeignKey("AdId")]
        public virtual Ad Ad { get; set; } = null!;

        [ForeignKey("UserId")]
        public virtual User User { get; set; } = null!;
    }
}





