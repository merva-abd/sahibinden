/*
 * Sahibinden Project - Program.cs
 * Bu dosya uygulamanın giriş noktasıdır.
 * Tüm servislerin ve middleware'lerin yapılandırması burada yapılır.
 */

using Microsoft.EntityFrameworkCore;
using SahibindenProject.Data;
using SahibindenProject.Models;

// Web uygulaması builder'ını oluştur
// Bu builder, uygulamanın tüm yapılandırmasını yönetir
var builder = WebApplication.CreateBuilder(args);

// MVC Controller ve View servislerini ekle
// Bu sayede Controller'lar ve Razor View'lar kullanılabilir
builder.Services.AddControllersWithViews();

// SQL Server veritabanı bağlantı string'ini al
// appsettings.json'dan okunur, yoksa varsayılan değer kullanılır
var connectionString = builder.Configuration.GetConnectionString("DefaultConnection") 
    ?? "Server=localhost;Database=SahibindenDB;Trusted_Connection=True;TrustServerCertificate=True;";

// Entity Framework Core DbContext'i yapılandır
// ApplicationDbContext, veritabanı işlemleri için kullanılacak
builder.Services.AddDbContext<ApplicationDbContext>(options =>
    options.UseSqlServer(connectionString));

// Session yönetimi için servisleri ekle
// Kullanıcı oturum bilgilerini saklamak için gerekli
builder.Services.AddDistributedMemoryCache(); // Session verilerini bellekte sakla
builder.Services.AddSession(options =>
{
    options.IdleTimeout = TimeSpan.FromMinutes(30); // Oturum 30 dakika sonra sona erer
    options.Cookie.HttpOnly = true; // Cookie'ye JavaScript'ten erişilemez (güvenlik)
    options.Cookie.IsEssential = true; // GDPR uyumluluğu için gerekli
});

// Uygulamayı build et
var app = builder.Build();

// HTTP istek pipeline'ını yapılandır
// Middleware'ler sırayla çalışır

// Geliştirme ortamı dışında hata yönetimi
if (!app.Environment.IsDevelopment())
{
    app.UseExceptionHandler("/Home/Error"); // Hataları /Home/Error sayfasına yönlendir
    app.UseHsts(); // HTTP Strict Transport Security (güvenlik)
}

app.UseHttpsRedirection(); // HTTP isteklerini HTTPS'e yönlendir
app.UseStaticFiles(); // wwwroot klasöründeki statik dosyaları (CSS, JS, resimler) sun

app.UseRouting(); // URL routing'i etkinleştir

app.UseSession(); // Session middleware'ini kullan (kullanıcı oturum bilgileri için)

app.UseAuthorization(); // Yetkilendirme kontrolü

// Varsayılan route yapılandırması
// URL formatı: /Controller/Action/Id
// Örnek: /Home/Index, /Ad/Details/5
app.MapControllerRoute(
    name: "default",
    pattern: "{controller=Home}/{action=Index}/{id?}");

// Uygulamayı çalıştır
app.Run();

