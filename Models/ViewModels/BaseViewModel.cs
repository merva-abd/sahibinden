namespace SahibindenProject.Models.ViewModels
{
    public class BaseViewModel
    {
        public int? CurrentUserId { get; set; }
        public string? CurrentUsername { get; set; }
        public string? CurrentUserRole { get; set; }
        public string PageTitle { get; set; } = "Sahibinden";
    }
}
