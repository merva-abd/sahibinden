# Sahibinden Project

Bu proje, sahibinden.com benzeri bir emlak ilan sitesidir. Konut ve bina kategorilerinde ilan verme, arama, mesajlaşma ve soru-cevap özelliklerini içerir.

## Proje Gereksinimleri

- .NET 8.0 SDK
- Microsoft SQL Server (2019 veya üzeri)
- Visual Studio 2022 veya Visual Studio Code

## Kurulum

### 1. Veritabanı Kurulumu

1. SQL Server Management Studio (SSMS) veya Azure Data Studio'yu açın
2. `Database/SahibindenDB.sql` dosyasını açın
3. Script'i çalıştırarak veritabanını oluşturun
4. Veritabanı başarıyla oluşturulduğunda şu nesneler oluşturulmuş olacaktır:
   - 6 Tablo (Users, Categories, Ads, Photos, Messages, Questions)
   - 5 Stored Procedure
   - 4 Trigger
   - 1 View
   - 3 Function
   - Seed data (Admin kullanıcı, 10 firma, 2 kategori)

### 2. Bağlantı String Ayarları

`appsettings.json` dosyasındaki connection string'i kendi SQL Server ayarlarınıza göre düzenleyin:

```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=localhost;Database=SahibindenDB;Trusted_Connection=True;TrustServerCertificate=True;"
  }
}
```

### 3. Projeyi Çalıştırma

```bash
# Projeyi restore edin
dotnet restore

# Projeyi çalıştırın
dotnet run
```

Tarayıcınızda `https://localhost:5001` veya `http://localhost:5000` adresine gidin.

## Özellikler

### Kullanıcı Rolleri

1. **Admin**: Tüm sistem yönetimi, istatistikler
2. **User**: İlan arama, soru sorma, mesaj gönderme
3. **FirmaSahibi**: İlan verme, sorulara cevap verme, mesajlaşma

### Ana Özellikler

- ✅ İlan verme (sadece Konut ve Bina kategorileri)
- ✅ İlan arama (fiyat, şehir, kategori, tarih filtreleri)
- ✅ Soru sorma (müşteriler satıcılara soru sorabilir)
- ✅ Mesajlaşma sistemi
- ✅ Fotoğraf yükleme
- ✅ Admin paneli ve istatistikler

## Veritabanı Nesneleri

### Stored Procedures (5 adet)

1. **sp_GetAdsBySearch**: İlan arama
2. **sp_GetUserAds**: Kullanıcının ilanlarını getir
3. **sp_GetAdDetails**: İlan detaylarını getir ve view count artır
4. **sp_GetUserMessages**: Kullanıcı mesajlarını getir
5. **sp_GetStatistics**: İstatistikleri getir (Admin için)

### Triggers (4 adet)

1. **trg_UpdateAdDate**: İlan güncellendiğinde tarihi güncelle
2. **trg_SetPrimaryPhoto**: İlk fotoğrafı otomatik primary yap
3. **trg_LogMessageActivity**: Mesaj aktivitelerini logla
4. **trg_PreventDeleteUserWithAds**: Aktif ilanı olan kullanıcıyı silmeyi engelle

### Views (1 adet)

1. **vw_ActiveAdsWithDetails**: Aktif ilanların detaylı görünümü

### Functions (3 adet)

1. **fn_GetUserTotalAdValue**: Kullanıcının toplam ilan değeri
2. **fn_GetAdCountByCity**: Şehre göre ilan sayısı
3. **fn_GetAverageQuestionResponseTime**: Ortalama cevap süresi

## ER Diyagramı

Detaylı ER diyagramı için `ER_Diagram.md` dosyasına bakın.

## Test Kullanıcıları

Veritabanı oluşturulduğunda otomatik olarak şu kullanıcılar eklenir:

- **Admin**: 
  - Username: `admin`
  - Password: `admin123`

- **Firmalar** (10 adet):
  - Username: `firma1` - `firma10`
  - Password: `firma123`
  - Her birinin farklı bir firma adı vardır

## Proje Yapısı

```
sahibinden_project/
├── Controllers/          # MVC Controllers
│   ├── HomeController.cs
│   ├── AdController.cs
│   ├── AccountController.cs
│   ├── MessageController.cs
│   ├── QuestionController.cs
│   └── AdminController.cs
├── Models/              # Entity Models
│   ├── User.cs
│   ├── Ad.cs
│   ├── Category.cs
│   ├── Photo.cs
│   ├── Message.cs
│   └── Question.cs
├── Data/                # DbContext
│   └── ApplicationDbContext.cs
├── Views/               # Razor Views
│   ├── Home/
│   ├── Ad/
│   ├── Account/
│   ├── Message/
│   └── Admin/
├── Database/            # SQL Scripts
│   └── SahibindenDB.sql
├── Program.cs           # Application entry point
├── appsettings.json     # Configuration
├── ER_Diagram.md        # ER Diagram documentation
└── README.md           # This file
```

## Sunum İçin Notlar

1. **ER Diyagramı**: `ER_Diagram.md` dosyasındaki diyagramı gösterin ve açıklayın
2. **Stored Procedures**: Her birini SSMS'de çalıştırıp sonuçları gösterin
3. **Triggers**: Trigger'ları test edin (örneğin ilan güncelleme, fotoğraf ekleme)
4. **View**: Admin panelindeki "View Kullanımı" sayfasını gösterin
5. **Functions**: Functions'ları SSMS'de test edin

## Önemli Notlar

- Proje Microsoft SQL Server kullanmaktadır (zorunluluk)
- Tüm veritabanı nesneleri `Database/SahibindenDB.sql` dosyasında tanımlanmıştır
- Entity Framework Core kullanılmıştır
- Session yönetimi için in-memory cache kullanılmıştır
- Şifreler şu an için plain text olarak saklanmaktadır (production için hash'lenmelidir)

## Lisans

Bu proje eğitim amaçlıdır.





