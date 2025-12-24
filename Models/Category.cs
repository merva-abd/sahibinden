using System.ComponentModel.DataAnnotations;

namespace SahibindenProject.Models
{
    public class Category
    {
        [Key]
        public int CategoryId { get; set; }

        [Required]
        [StringLength(100)]
        public string Name { get; set; } = string.Empty;

        [StringLength(500)]
        public string? Description { get; set; }

        // Navigation properties
        public virtual ICollection<Ad> Ads { get; set; } = new List<Ad>();
    }
}





