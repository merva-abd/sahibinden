/*
 * HomeController.cs
 * Ana sayfa ve genel sayfaları yöneten controller
 */

using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using SahibindenProject.Data;
using SahibindenProject.Models;

namespace SahibindenProject.Controllers
{
    /// <summary>
    /// Ana sayfa controller'ı
    /// </summary>
    public class HomeController : Controller
    {
        // Entity Framework DbContext - Veritabanı işlemleri için
        private readonly ApplicationDbContext _context;

        // Constructor - Dependency Injection
        public HomeController(ApplicationDbContext context)
        {
            _context = context;
        }

        /// <summary>
        /// Ana sayfa - Son eklenen ilanları gösterir
        /// Entity Framework ile veritabanından son 12 aktif ilanı çeker
        /// </summary>
        public IActionResult Index()
        {
            // Son eklenen 12 aktif ilanı getir
            // Include ile ilişkili tabloları (Category, User, Photos) da yükle
            var recentAds = _context.Ads
                .Include(a => a.Category)      // Kategori bilgisi
                .Include(a => a.User)          // Satıcı bilgisi
                .Include(a => a.Photos)        // Fotoğraflar
                .Where(a => a.IsActive)        // Sadece aktif ilanlar
                .OrderByDescending(a => a.CreatedDate)  // En yeni önce
                .Take(12)                      // İlk 12 kayıt
                .ToList();                     // Listeye çevir

            return View(recentAds);
        }

        public IActionResult Privacy()
        {
            return View();
        }
    }
}

