namespace SahibindenProject.Models.ViewModels
{
    public class AdDetailsViewModel : BaseViewModel
    {
        public Ad Ad { get; set; } = null!;
        public List<Photo> Photos { get; set; } = new();
        public List<Question> Questions { get; set; } = new();
        
        // Helper derived properties for cleaner Razor views
        public bool IsOwner => CurrentUserId.HasValue && Ad != null && Ad.UserId == CurrentUserId.Value;
        public bool IsAdmin => CurrentUserRole == "Admin";
        public bool CanManage => IsOwner || IsAdmin;
    }
}
