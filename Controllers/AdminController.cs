using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.SqlClient;
using SahibindenProject.Data;

namespace SahibindenProject.Controllers
{
    public class AdminController : Controller
    {
        private readonly ApplicationDbContext _context;
        private readonly IConfiguration _configuration;

        public AdminController(ApplicationDbContext context, IConfiguration configuration)
        {
            _context = context;
            _configuration = configuration;
        }

        // Admin kontrolü
        private bool IsAdmin()
        {
            var role = HttpContext.Session.GetString("Role");
            return role == "Admin";
        }

        // GET: Admin/Index
        public IActionResult Index()
        {
            if (!IsAdmin())
            {
                return RedirectToAction("Login", "Account");
            }

            var connectionString = _configuration.GetConnectionString("DefaultConnection")
                ?? "Server=localhost;Database=SahibindenDB;Trusted_Connection=True;TrustServerCertificate=True;";

            var stats = new Dictionary<string, object>();

            using (var connection = new SqlConnection(connectionString))
            {
                connection.Open();
                var command = new SqlCommand("sp_GetStatistics", connection)
                {
                    CommandType = System.Data.CommandType.StoredProcedure
                };

                using (var reader = command.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        stats["TotalUsers"] = reader.GetInt32(0);
                        stats["TotalCompanies"] = reader.GetInt32(1);
                        stats["ActiveAds"] = reader.GetInt32(2);
                        stats["TotalAds"] = reader.GetInt32(3);
                        stats["TotalMessages"] = reader.GetInt32(4);
                        stats["TotalQuestions"] = reader.GetInt32(5);
                        stats["AnsweredQuestions"] = reader.GetInt32(6);
                        stats["TotalViews"] = reader.IsDBNull(7) ? 0 : reader.GetInt32(7);
                        stats["AveragePrice"] = reader.IsDBNull(8) ? 0 : reader.GetDecimal(8);
                        stats["TotalCities"] = reader.GetInt32(9);
                    }
                }
            }

            return View(stats);
        }

        // GET: Admin/ViewUsage
        public IActionResult ViewUsage()
        {
            if (!IsAdmin())
            {
                return RedirectToAction("Login", "Account");
            }

            var connectionString = _configuration.GetConnectionString("DefaultConnection")
                ?? "Server=localhost;Database=SahibindenDB;Trusted_Connection=True;TrustServerCertificate=True;";

            var ads = new List<object>();

            using (var connection = new SqlConnection(connectionString))
            {
                connection.Open();
                var command = new SqlCommand("SELECT * FROM vw_ActiveAdsWithDetails", connection);

                using (var reader = command.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        ads.Add(new
                        {
                            AdId = reader.GetInt32(0),
                            Title = reader.GetString(1),
                            Price = reader.GetDecimal(2),
                            City = reader.GetString(3),
                            District = reader.IsDBNull(4) ? null : reader.GetString(4),
                            CreatedDate = reader.GetDateTime(5),
                            ViewCount = reader.GetInt32(6),
                            CategoryName = reader.GetString(7),
                            SellerUsername = reader.GetString(8),
                            CompanyName = reader.IsDBNull(9) ? null : reader.GetString(9),
                            PhotoCount = reader.GetInt32(12),
                            QuestionCount = reader.GetInt32(13)
                        });
                    }
                }
            }

            return View(ads);
        }
    }
}





