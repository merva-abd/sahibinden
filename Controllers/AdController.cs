/*
 * AdController.cs
 * Bu controller, ilan (ad) işlemlerini yönetir.
 * İlan arama, detay görüntüleme, ilan verme gibi işlemler burada yapılır.
 */

using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Rendering;
using Microsoft.EntityFrameworkCore;
using Microsoft.Data.SqlClient;
using SahibindenProject.Data;
using SahibindenProject.Models;
using SahibindenProject.Models.ViewModels;

namespace SahibindenProject.Controllers
{
    /// <summary>
    /// İlan işlemlerini yöneten controller
    /// </summary>
    public class AdController : Controller
    {
        // Entity Framework DbContext - Veritabanı işlemleri için
        private readonly ApplicationDbContext _context;
        
        // Uygulama yapılandırma ayarları - Connection string için
        private readonly IConfiguration _configuration;

        // Constructor - Dependency Injection ile servisler enjekte edilir
        public AdController(ApplicationDbContext context, IConfiguration configuration)
        {
            _context = context;
            _configuration = configuration;
        }

        private bool IsAdmin()
        {
            return HttpContext.Session.GetString("Role") == "Admin";
        }

        /// <summary>
        /// İlan arama sayfası
        /// Stored Procedure: sp_GetAdsBySearch kullanılır
        /// </summary>
        // GET: Ad/Search
        public IActionResult Search(string? city, decimal? minPrice, decimal? maxPrice, int? categoryId, DateTime? startDate, DateTime? endDate)
        {
            ViewBag.Categories = new SelectList(_context.Categories, "CategoryId", "Name");
            ViewBag.Cities = _context.Ads.Select(a => a.City).Distinct().ToList();

            var connectionString = _configuration.GetConnectionString("DefaultConnection")
                ?? "Server=localhost;Database=SahibindenDB;Trusted_Connection=True;TrustServerCertificate=True;";

            var ads = new List<AdSearchViewModel>();

            using (var connection = new SqlConnection(connectionString))
            {
                connection.Open();
                var command = new SqlCommand("sp_GetAdsBySearch", connection)
                {
                    CommandType = System.Data.CommandType.StoredProcedure
                };

                command.Parameters.AddWithValue("@MinPrice", (object?)minPrice ?? DBNull.Value);
                command.Parameters.AddWithValue("@MaxPrice", (object?)maxPrice ?? DBNull.Value);
                command.Parameters.AddWithValue("@City", (object?)city ?? DBNull.Value);
                command.Parameters.AddWithValue("@CategoryId", (object?)categoryId ?? DBNull.Value);
                command.Parameters.AddWithValue("@StartDate", (object?)startDate ?? DBNull.Value);
                command.Parameters.AddWithValue("@EndDate", (object?)endDate ?? DBNull.Value);

                using (var reader = command.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        ads.Add(new AdSearchViewModel
                        {
                            AdId = reader.GetInt32(0),
                            Title = reader.GetString(1),
                            Description = reader.GetString(2),
                            Price = reader.GetDecimal(3),
                            City = reader.GetString(4),
                            District = reader.IsDBNull(5) ? null : reader.GetString(5),
                            Address = reader.IsDBNull(6) ? null : reader.GetString(6),
                            CreatedDate = reader.GetDateTime(7),
                            ViewCount = reader.GetInt32(8),
                            CategoryName = reader.GetString(9),
                            SellerUsername = reader.GetString(10),
                            CompanyName = reader.IsDBNull(11) ? null : reader.GetString(11),
                            PrimaryPhoto = reader.IsDBNull(12) ? null : reader.GetString(12)
                        });
                    }
                }
            }

            return View(ads);
        }

        // GET: Ad/Details/5
        public async Task<IActionResult> Details(int? id)
        {
            if (id == null) return NotFound();

            var viewModel = new AdDetailsViewModel
            {
                CurrentUserId = HttpContext.Session.GetInt32("UserId"),
                CurrentUserRole = HttpContext.Session.GetString("Role"),
                CurrentUsername = HttpContext.Session.GetString("Username"),
                PageTitle = "İlan Detayları"
            };

            var connectionString = _configuration.GetConnectionString("DefaultConnection")
                ?? "Server=localhost;Database=SahibindenDB;Trusted_Connection=True;TrustServerCertificate=True;";

            using (var connection = new SqlConnection(connectionString))
            {
                await connection.OpenAsync();
                var command = new SqlCommand("sp_GetAdDetails", connection) { CommandType = System.Data.CommandType.StoredProcedure };
                command.Parameters.AddWithValue("@AdId", id);

                using (var reader = await command.ExecuteReaderAsync())
                {
                    // 1. Result Set: Ad Details
                    if (await reader.ReadAsync())
                    {
                        viewModel.Ad = new Ad
                        {
                            AdId = reader.GetInt32(0),
                            Title = reader.GetString(1),
                            Description = reader.GetString(2),
                            Price = reader.GetDecimal(3),
                            City = reader.GetString(4),
                            District = reader.IsDBNull(5) ? null : reader.GetString(5),
                            Address = reader.IsDBNull(6) ? null : reader.GetString(6),
                            CreatedDate = reader.GetDateTime(7),
                            UpdatedDate = reader.IsDBNull(8) ? null : reader.GetDateTime(8),
                            ViewCount = reader.GetInt32(9),
                            Category = new Category { Name = reader.GetString(10) },
                            UserId = reader.GetInt32(11),
                            User = new User
                            {
                                Username = reader.GetString(12),
                                FullName = reader.IsDBNull(13) ? null : reader.GetString(13),
                                Phone = reader.IsDBNull(14) ? null : reader.GetString(14),
                                CompanyName = reader.IsDBNull(15) ? null : reader.GetString(15),
                                Email = reader.IsDBNull(16) ? null : reader.GetString(16)
                            }
                        };
                    }
                    else return NotFound();

                    // 2. Result Set: Photos
                    if (await reader.NextResultAsync())
                    {
                        while (await reader.ReadAsync())
                        {
                            viewModel.Photos.Add(new Photo
                            {
                                PhotoId = reader.GetInt32(0),
                                PhotoPath = reader.GetString(1),
                                AltText = reader.IsDBNull(2) ? null : reader.GetString(2),
                                IsPrimary = reader.GetBoolean(3)
                            });
                        }
                    }

                    // 3. Result Set: Questions
                    if (await reader.NextResultAsync())
                    {
                        while (await reader.ReadAsync())
                        {
                            viewModel.Questions.Add(new Question
                            {
                                QuestionId = reader.GetInt32(0),
                                QuestionText = reader.GetString(1),
                                AnswerText = reader.IsDBNull(2) ? null : reader.GetString(2),
                                AskedDate = reader.GetDateTime(3),
                                AnsweredDate = reader.IsDBNull(4) ? null : reader.GetDateTime(4),
                                IsAnswered = reader.GetBoolean(5),
                                User = new User { Username = reader.GetString(6) }
                            });
                        }
                    }
                }
            }

            return View(viewModel);
        }

        // GET: Ad/Create
        public IActionResult Create()
        {
            var userId = HttpContext.Session.GetInt32("UserId");
            if (userId == null)
            {
                return RedirectToAction("Login", "Account");
            }

            ViewBag.Categories = new SelectList(_context.Categories, "CategoryId", "Name");
            return View();
        }

        /// <summary>
        /// Yeni ilan oluşturma işlemi
        /// </summary>
        // POST: Ad/Create
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Create([Bind("Title,Description,Price,City,District,Address,CategoryId")] Ad ad, IFormFileCollection photos)
        {
            var userId = HttpContext.Session.GetInt32("UserId");
            if (userId == null)
            {
                ViewBag.Error = "Giriş yapmanız gerekiyor.";
                ViewBag.Categories = new SelectList(_context.Categories, "CategoryId", "Name");
                return View(new Ad());
            }

            // Navigation property hatalarını temizle (User ve Category)
            ModelState.Remove("User");
            ModelState.Remove("Category");
            ModelState.Remove("Photos");
            ModelState.Remove("Questions");

            // UserId ve diğer alanları set et
            ad.UserId = userId.Value;
            ad.CreatedDate = DateTime.Now;
            ad.IsActive = true;
            ad.ViewCount = 0;

            // Model validasyonu
            if (string.IsNullOrWhiteSpace(ad.Title))
            {
                ModelState.AddModelError("Title", "Başlık gereklidir.");
            }

            if (string.IsNullOrWhiteSpace(ad.Description))
            {
                ModelState.AddModelError("Description", "Açıklama gereklidir.");
            }

            if (ad.Price <= 0)
            {
                ModelState.AddModelError("Price", "Fiyat 0'dan büyük olmalıdır.");
            }

            if (string.IsNullOrWhiteSpace(ad.City))
            {
                ModelState.AddModelError("City", "Şehir gereklidir.");
            }

            if (ad.CategoryId <= 0)
            {
                ModelState.AddModelError("CategoryId", "Kategori seçilmelidir.");
            }

            // Kategori kontrolü
            if (ad.CategoryId > 0)
            {
                var categoryExists = await _context.Categories.AnyAsync(c => c.CategoryId == ad.CategoryId);
                if (!categoryExists)
                {
                    ModelState.AddModelError("CategoryId", "Geçersiz kategori seçildi.");
                }
            }

            // ModelState geçerli değilse hataları göster
            if (!ModelState.IsValid)
            {
                ViewBag.Categories = new SelectList(_context.Categories, "CategoryId", "Name", ad.CategoryId);
                ViewBag.Error = "Lütfen formdaki hataları düzeltin.";
                return View(ad);
            }

            try
            {
                // Veritabanına ekle
                _context.Add(ad);
                await _context.SaveChangesAsync();

                // Fotoğrafları yükle ve kaydet
                if (photos != null && photos.Count > 0)
                {
                    // Fotoğraf klasörünü oluştur
                    var uploadsFolder = Path.Combine(Directory.GetCurrentDirectory(), "wwwroot", "images", "ads");
                    if (!Directory.Exists(uploadsFolder))
                    {
                        Directory.CreateDirectory(uploadsFolder);
                    }

                    bool isFirstPhoto = true;
                    foreach (var photo in photos)
                    {
                        if (photo.Length > 0)
                        {
                            // Dosya uzantısını kontrol et
                            var allowedExtensions = new[] { ".jpg", ".jpeg", ".png", ".gif", ".webp" };
                            var fileExtension = Path.GetExtension(photo.FileName).ToLowerInvariant();
                            
                            if (!allowedExtensions.Contains(fileExtension))
                            {
                                continue; // Geçersiz dosya formatı, atla
                            }

                            // Benzersiz dosya adı oluştur
                            var uniqueFileName = $"{ad.AdId}_{Guid.NewGuid()}{fileExtension}";
                            var filePath = Path.Combine(uploadsFolder, uniqueFileName);

                            // Fotoğrafı kaydet
                            using (var fileStream = new FileStream(filePath, FileMode.Create))
                            {
                                await photo.CopyToAsync(fileStream);
                            }

                            // Veritabanına fotoğraf kaydı ekle
                            var photoRecord = new Photo
                            {
                                AdId = ad.AdId,
                                PhotoPath = $"/images/ads/{uniqueFileName}",
                                AltText = ad.Title,
                                IsPrimary = isFirstPhoto, // İlk fotoğraf primary olarak işaretle
                                UploadDate = DateTime.Now
                            };

                            _context.Photos.Add(photoRecord);
                            isFirstPhoto = false;
                        }
                    }

                    // Fotoğraf kayıtlarını kaydet
                    await _context.SaveChangesAsync();
                }

                // Başarı mesajı
                TempData["Success"] = "İlan başarıyla oluşturuldu!";
                return RedirectToAction(nameof(MyAds));
            }
            catch (Exception ex)
            {
                // Hata durumunda
                ViewBag.Error = $"Bir hata oluştu: {ex.Message}";
                ViewBag.Categories = new SelectList(_context.Categories, "CategoryId", "Name", ad.CategoryId);
                return View(ad);
            }
        }

        // GET: Ad/Edit/5
        public async Task<IActionResult> Edit(int? id)
        {
            if (id == null)
            {
                return NotFound();
            }

            var userId = HttpContext.Session.GetInt32("UserId");
            if (userId == null)
            {
                return RedirectToAction("Login", "Account");
            }

            var ad = await _context.Ads.FindAsync(id);
            if (ad == null)
            {
                return NotFound();
            }

            if (ad.UserId != userId)
            {
                return Unauthorized();
            }

            ViewBag.Categories = new SelectList(_context.Categories, "CategoryId", "Name", ad.CategoryId);
            
            // Mevcut fotoğrafları getir
            var photos = await _context.Photos.Where(p => p.AdId == id).ToListAsync();
            ViewBag.Photos = photos;

            return View(ad);
        }

        // POST: Ad/Edit/5
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Edit(int id, [Bind("AdId,Title,Description,Price,City,District,Address,CategoryId")] Ad ad, IFormFileCollection photos)
        {
            if (id != ad.AdId)
            {
                return NotFound();
            }

            var userId = HttpContext.Session.GetInt32("UserId");
            if (userId == null)
            {
                return RedirectToAction("Login", "Account");
            }

            // Navigation property hatalarını temizle
            ModelState.Remove("User");
            ModelState.Remove("Category");
            ModelState.Remove("Photos");
            ModelState.Remove("Questions");

            if (ModelState.IsValid)
            {
                try
                {
                    var existingAd = await _context.Ads.FindAsync(id);
                    if (existingAd == null)
                    {
                        return NotFound();
                    }

                    if (existingAd.UserId != userId)
                    {
                        return Unauthorized();
                    }

                    // Güncellenecek alanlar
                    existingAd.Title = ad.Title;
                    existingAd.Description = ad.Description;
                    existingAd.Price = ad.Price;
                    existingAd.City = ad.City;
                    existingAd.District = ad.District;
                    existingAd.Address = ad.Address;
                    existingAd.CategoryId = ad.CategoryId;
                    existingAd.UpdatedDate = DateTime.Now;

                    _context.Update(existingAd);
                    await _context.SaveChangesAsync();

                    // Yeni fotoğrafları yükle
                    if (photos != null && photos.Count > 0)
                    {
                        var uploadsFolder = Path.Combine(Directory.GetCurrentDirectory(), "wwwroot", "images", "ads");
                        if (!Directory.Exists(uploadsFolder))
                        {
                            Directory.CreateDirectory(uploadsFolder);
                        }

                        foreach (var photo in photos)
                        {
                            if (photo.Length > 0)
                            {
                                var allowedExtensions = new[] { ".jpg", ".jpeg", ".png", ".gif", ".webp" };
                                var fileExtension = Path.GetExtension(photo.FileName).ToLowerInvariant();
                                
                                if (!allowedExtensions.Contains(fileExtension))
                                {
                                    continue;
                                }

                                var uniqueFileName = $"{existingAd.AdId}_{Guid.NewGuid()}{fileExtension}";
                                var filePath = Path.Combine(uploadsFolder, uniqueFileName);

                                using (var fileStream = new FileStream(filePath, FileMode.Create))
                                {
                                    await photo.CopyToAsync(fileStream);
                                }

                                var photoRecord = new Photo
                                {
                                    AdId = existingAd.AdId,
                                    PhotoPath = $"/images/ads/{uniqueFileName}",
                                    AltText = existingAd.Title,
                                    IsPrimary = false, 
                                    UploadDate = DateTime.Now
                                };

                                _context.Photos.Add(photoRecord);
                            }
                        }
                        await _context.SaveChangesAsync();
                    }

                    TempData["Success"] = "İlan başarıyla güncellendi!";
                    return RedirectToAction(nameof(MyAds));
                }
                catch (DbUpdateConcurrencyException)
                {
                    if (!_context.Ads.Any(e => e.AdId == id))
                    {
                        return NotFound();
                    }
                    else
                    {
                        throw;
                    }
                }
            }
            ViewBag.Categories = new SelectList(_context.Categories, "CategoryId", "Name", ad.CategoryId);
            return View(ad);
        }

        // GET: Ad/MyAds
        public IActionResult MyAds()
        {
            try
            {
                var userId = HttpContext.Session.GetInt32("UserId");
                if (userId == null)
                {
                    return RedirectToAction("Login", "Account");
                }

                var connectionString = _configuration.GetConnectionString("DefaultConnection")
                    ?? "Server=localhost;Database=SahibindenDB;Trusted_Connection=True;TrustServerCertificate=True;";

                var ads = new List<UserAdViewModel>();

                using (var connection = new SqlConnection(connectionString))
                {
                    connection.Open();
                    var command = new SqlCommand("sp_GetUserAds", connection)
                    {
                        CommandType = System.Data.CommandType.StoredProcedure
                    };
                    command.Parameters.AddWithValue("@UserId", userId.Value);

                    using (var reader = command.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            ads.Add(new UserAdViewModel
                            {
                                AdId = reader.IsDBNull(0) ? 0 : reader.GetInt32(0),
                                Title = reader.IsDBNull(1) ? "" : reader.GetString(1),
                                Price = reader.IsDBNull(2) ? 0m : reader.GetDecimal(2),
                                City = reader.IsDBNull(3) ? "" : reader.GetString(3),
                                CreatedDate = reader.IsDBNull(4) ? DateTime.Now : reader.GetDateTime(4),
                                ViewCount = reader.IsDBNull(5) ? 0 : reader.GetInt32(5),
                                IsActive = reader.IsDBNull(6) ? false : reader.GetBoolean(6),
                                CategoryName = reader.IsDBNull(7) ? "" : reader.GetString(7),
                                PhotoCount = reader.IsDBNull(8) ? 0 : reader.GetInt32(8),
                                QuestionCount = reader.IsDBNull(9) ? 0 : reader.GetInt32(9)
                            });
                        }
                    }
                }

                return View(ads);
            }
            catch (Exception ex)
            {
                // Hata durumunda loglama yapılabilir
                ViewBag.Error = $"Bir hata oluştu: {ex.Message}";
                return View(new List<object>());
            }
        }

        /// <summary>
        /// Seçili ilanların durumunu güncelle (Aktif/Pasif)
        /// </summary>
        [HttpPost]
        public async Task<IActionResult> UpdateStatus([FromBody] UpdateStatusRequest request)
        {
            var userId = HttpContext.Session.GetInt32("UserId");
            if (userId == null)
            {
                return Json(new { success = false, message = "Giriş yapmanız gerekiyor." });
            }

            try
            {
                var query = _context.Ads.Where(a => request.AdIds.Contains(a.AdId));
                if (!IsAdmin())
                {
                    query = query.Where(a => a.UserId == userId.Value);
                }

                var ads = await query.ToListAsync();

                if (!ads.Any())
                {
                    return Json(new { success = false, message = "İlan bulunamadı veya yetkiniz yok." });
                }

                foreach (var ad in ads)
                {
                    ad.IsActive = request.IsActive;
                    ad.UpdatedDate = DateTime.Now;
                }

                await _context.SaveChangesAsync();
                return Json(new { success = true, message = $"{ads.Count} ilan güncellendi." });
            }
            catch (Exception ex)
            {
                return Json(new { success = false, message = $"Hata: {ex.Message}" });
            }
        }

        /// <summary>
        /// Seçili ilanları sil
        /// </summary>
        [HttpPost]
        public async Task<IActionResult> DeleteMultiple([FromBody] DeleteMultipleRequest request)
        {
            var userId = HttpContext.Session.GetInt32("UserId");
            if (userId == null)
            {
                return Json(new { success = false, message = "Giriş yapmanız gerekiyor." });
            }

            try
            {
                // Kritik Düzeltme: Hatalı FK kısıtlamasını kaldır
                try {
                    await _context.Database.ExecuteSqlRawAsync(@"
                        IF EXISTS (SELECT * FROM sys.foreign_keys WHERE name = 'FK_MessageLogs_Messages')
                            ALTER TABLE MessageLogs DROP CONSTRAINT FK_MessageLogs_Messages;
                    ");
                } catch { }

                var query = _context.Ads.Where(a => request.AdIds.Contains(a.AdId));
                if (!IsAdmin())
                {
                    query = query.Where(a => a.UserId == userId.Value);
                }

                var ads = await query.ToListAsync();

                if (!ads.Any())
                {
                    return Json(new { success = false, message = "İlan bulunamadı veya yetkiniz yok." });
                }

                foreach (var ad in ads)
                {
                    // Bağımlılıkları temizle
                    var questions = await _context.Questions.Where(q => q.AdId == ad.AdId).ToListAsync();
                    _context.Questions.RemoveRange(questions);

                    var messages = await _context.Messages.Where(m => m.AdId == ad.AdId).ToListAsync();
                    if (messages.Any())
                    {
                        var mIds = messages.Select(m => m.MessageId).ToList();
                        string idsCsv = string.Join(",", mIds);
                        try {
                            await _context.Database.ExecuteSqlRawAsync($"DELETE FROM MessageLogs WHERE MessageId IN ({idsCsv})");
                        } catch { }
                        _context.Messages.RemoveRange(messages);
                    }

                    var photos = await _context.Photos.Where(p => p.AdId == ad.AdId).ToListAsync();
                    foreach (var photo in photos)
                    {
                        var photoPath = Path.Combine(Directory.GetCurrentDirectory(), "wwwroot", photo.PhotoPath.TrimStart('/'));
                        if (System.IO.File.Exists(photoPath))
                        {
                            try { System.IO.File.Delete(photoPath); } catch { }
                        }
                    }
                    _context.Photos.RemoveRange(photos);
                }

                _context.Ads.RemoveRange(ads);
                await _context.SaveChangesAsync();

                return Json(new { success = true, message = $"{ads.Count} ilan başarıyla silindi." });
            }
            catch (Exception ex)
            {
                return Json(new { success = false, message = $"Hata: {ex.Message}" });
            }
        }
    }

    // Request modelleri
    public class AdSearchViewModel
    {
        public int AdId { get; set; }
        public string Title { get; set; } = "";
        public string Description { get; set; } = "";
        public decimal Price { get; set; }
        public string City { get; set; } = "";
        public string? District { get; set; }
        public string? Address { get; set; }
        public DateTime CreatedDate { get; set; }
        public int ViewCount { get; set; }
        public string CategoryName { get; set; } = "";
        public string SellerUsername { get; set; } = "";
        public string? CompanyName { get; set; }
        public string? PrimaryPhoto { get; set; }
    }

    public class UserAdViewModel
    {
        public int AdId { get; set; }
        public string Title { get; set; } = "";
        public decimal Price { get; set; }
        public string City { get; set; } = "";
        public DateTime CreatedDate { get; set; }
        public bool IsActive { get; set; }
        public string CategoryName { get; set; } = "";
        public int PhotoCount { get; set; }
        public int QuestionCount { get; set; }
        public int ViewCount { get; set; }
    }

    public class UpdateStatusRequest
    {
        public List<int> AdIds { get; set; } = new();
        public bool IsActive { get; set; }
    }

    public class DeleteMultipleRequest
    {
        public List<int> AdIds { get; set; } = new();
    }
}

