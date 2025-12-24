using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace SahibindenProject.Models
{
    public class Photo
    {
        [Key]
        public int PhotoId { get; set; }

        [Required]
        public int AdId { get; set; }

        [Required]
        [StringLength(500)]
        public string PhotoPath { get; set; } = string.Empty;

        [StringLength(200)]
        public string? AltText { get; set; }

        public bool IsPrimary { get; set; } = false;

        public DateTime UploadDate { get; set; } = DateTime.Now;

        // Navigation properties
        [ForeignKey("AdId")]
        public virtual Ad Ad { get; set; } = null!;
    }
}





