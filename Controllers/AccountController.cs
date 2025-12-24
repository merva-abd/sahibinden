/*
 * AccountController.cs
 * Kullanıcı hesap işlemlerini yöneten controller
 * Giriş, kayıt, çıkış işlemleri burada yapılır
 */

using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using SahibindenProject.Data;
using SahibindenProject.Models;

namespace SahibindenProject.Controllers
{
    /// <summary>
    /// Kullanıcı hesap işlemleri controller'ı
    /// </summary>
    public class AccountController : Controller
    {
        // Entity Framework DbContext
        private readonly ApplicationDbContext _context;

        // Constructor
        public AccountController(ApplicationDbContext context)
        {
            _context = context;
        }

        /// <summary>
        /// Giriş sayfasını gösterir
        /// </summary>
        // GET: Account/Login
        public IActionResult Login()
        {
            return View();
        }

        /// <summary>
        /// Kullanıcı giriş işlemi
        /// Kullanıcı adı ve şifre kontrolü yapılır
        /// Başarılı olursa session'a kullanıcı bilgileri kaydedilir
        /// </summary>
        /// <param name="username">Kullanıcı adı</param>
        /// <param name="password">Şifre</param>
        // POST: Account/Login
        [HttpPost]
        [ValidateAntiForgeryToken] // CSRF saldırılarına karşı koruma
        public async Task<IActionResult> Login(string username, string password)
        {
            // Kullanıcı adı ve şifre boş mu kontrol et
            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(password))
            {
                ViewBag.Error = "Kullanıcı adı ve şifre gereklidir.";
                return View();
            }

            // Kullanıcı adı ve şifreyi trim et (başında/sonunda boşluk varsa temizle)
            username = username.Trim();
            password = password.Trim();

            try
            {
                // Önce kullanıcıyı sadece username ile bul
                var user = await _context.Users
                    .FirstOrDefaultAsync(u => u.Username.Trim() == username);

                // Kullanıcı bulunamadıysa
                if (user == null)
                {
                    ViewBag.Error = $"Kullanıcı adı bulunamadı: '{username}'. Lütfen kontrol edin.";
                    return View();
                }

                // Kullanıcı aktif değilse
                if (!user.IsActive)
                {
                    ViewBag.Error = "Bu kullanıcı hesabı pasif durumda.";
                    return View();
                }

                // Şifre kontrolü - tam eşleşme
                if (user.Password.Trim() != password)
                {
                    ViewBag.Error = "Şifre hatalı. Lütfen şifrenizi kontrol edin.";
                    return View();
                }

                // Giriş başarılı - Session'a kullanıcı bilgilerini kaydet
                HttpContext.Session.SetInt32("UserId", user.UserId);      // Kullanıcı ID
                HttpContext.Session.SetString("Username", user.Username);   // Kullanıcı adı
                HttpContext.Session.SetString("Role", user.Role);         // Rol (Admin, User, FirmaSahibi)

                // Ana sayfaya yönlendir
                return RedirectToAction("Index", "Home");
            }
            catch (Exception ex)
            {
                ViewBag.Error = $"Bir hata oluştu: {ex.Message}";
                return View();
            }
        }

        // GET: Account/Register
        public IActionResult Register()
        {
            return View();
        }

        // POST: Account/Register
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Register(string username, string email, string password, string fullName, string phone, string role, string? companyName)
        {
            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
            {
                ViewBag.Error = "Kullanıcı adı, e-posta ve şifre gereklidir.";
                return View();
            }

            if (await _context.Users.AnyAsync(u => u.Username == username))
            {
                ViewBag.Error = "Bu kullanıcı adı zaten kullanılıyor.";
                return View();
            }

            if (await _context.Users.AnyAsync(u => u.Email == email))
            {
                ViewBag.Error = "Bu e-posta adresi zaten kullanılıyor.";
                return View();
            }

            var user = new User
            {
                Username = username,
                Email = email,
                Password = password,
                FullName = fullName,
                Phone = phone,
                Role = role ?? "User",
                CompanyName = role == "FirmaSahibi" ? companyName : null,
                CreatedDate = DateTime.Now,
                IsActive = true
            };

            _context.Users.Add(user);
            await _context.SaveChangesAsync();

            HttpContext.Session.SetInt32("UserId", user.UserId);
            HttpContext.Session.SetString("Username", user.Username);
            HttpContext.Session.SetString("Role", user.Role);

            return RedirectToAction("Index", "Home");
        }

        // GET: Account/Logout
        public IActionResult Logout()
        {
            HttpContext.Session.Clear();
            return RedirectToAction("Index", "Home");
        }
    }
}

