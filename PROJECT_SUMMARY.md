# Proje Özeti - Sahibinden Project

## Tamamlanan Gereksinimler

### ✅ 1. Teknoloji Stack
- **.NET 8.0** - ASP.NET Core MVC
- **Microsoft SQL Server** - Veritabanı (zorunluluk)
- **Entity Framework Core** - ORM

### ✅ 2. Veritabanı Yapısı

#### Tablolar (6 adet):
1. **Users** - Kullanıcılar (Admin, User, FirmaSahibi)
2. **Categories** - Kategoriler (Konut, Bina)
3. **Ads** - İlanlar
4. **Photos** - Fotoğraflar
5. **Messages** - Mesajlar
6. **Questions** - Sorular ve Cevaplar

#### İlişkiler:
- Users ↔ Ads: 1:N
- Categories ↔ Ads: 1:N
- Ads ↔ Photos: 1:N (CASCADE DELETE)
- Ads ↔ Questions: 1:N (CASCADE DELETE)
- Users ↔ Messages: 1:N (Sender/Receiver)
- Ads ↔ Messages: 1:N
- Users ↔ Questions: 1:N

### ✅ 3. Stored Procedures (5 adet - 20 puan)

1. **sp_GetAdsBySearch** (4 puan)
   - İlan arama fonksiyonu
   - Parametreler: MinPrice, MaxPrice, City, CategoryId, StartDate, EndDate
   - Kullanım: `/Ad/Search` sayfasında

2. **sp_GetUserAds** (4 puan)
   - Kullanıcının ilanlarını getirir
   - Parametre: UserId
   - Kullanım: `/Ad/MyAds` sayfasında

3. **sp_GetAdDetails** (4 puan)
   - İlan detaylarını getirir ve view count'u artırır
   - Parametre: AdId
   - Kullanım: `/Ad/Details/{id}` sayfasında

4. **sp_GetUserMessages** (4 puan)
   - Kullanıcının mesajlarını getirir
   - Parametreler: UserId, MessageType (All/Sent/Received)
   - Kullanım: `/Message` sayfasında

5. **sp_GetStatistics** (4 puan)
   - Admin paneli için istatistikleri getirir
   - Kullanım: `/Admin` sayfasında

### ✅ 4. Triggers (4 adet - 16 puan)

1. **trg_UpdateAdDate** (4 puan)
   - İlan güncellendiğinde UpdatedDate'i otomatik günceller
   - Tablo: Ads
   - Event: AFTER UPDATE

2. **trg_SetPrimaryPhoto** (4 puan)
   - İlk eklenen fotoğrafı otomatik primary yapar
   - Tablo: Photos
   - Event: AFTER INSERT

3. **trg_LogMessageActivity** (4 puan)
   - Mesaj işlemlerini (Insert/Update/Delete) loglar
   - Tablo: Messages
   - Event: AFTER INSERT, UPDATE, DELETE
   - Log tablosu: MessageLogs

4. **trg_PreventDeleteUserWithAds** (4 puan)
   - Aktif ilanı olan kullanıcının silinmesini engeller
   - Tablo: Users
   - Event: INSTEAD OF DELETE

### ✅ 5. View (1 adet - 2 puan)

1. **vw_ActiveAdsWithDetails** (2 puan)
   - Aktif ilanların detaylı görünümü
   - İçerik: İlan bilgileri, kategori, satıcı, fotoğraf sayısı, soru sayısı
   - Kullanım: `/Admin/ViewUsage` sayfasında

### ✅ 6. Functions (3 adet - 6 puan)

1. **fn_GetUserTotalAdValue** (2 puan)
   - Kullanıcının aktif ilanlarının toplam değerini hesaplar
   - Parametre: UserId
   - Return: DECIMAL(18,2)

2. **fn_GetAdCountByCity** (2 puan)
   - Belirli bir şehirdeki aktif ilan sayısını döner
   - Parametre: City (NVARCHAR)
   - Return: INT

3. **fn_GetAverageQuestionResponseTime** (2 puan)
   - Sorulara verilen ortalama cevap süresini saat cinsinden hesaplar
   - Parametre: UserId (NULL olabilir - tüm kullanıcılar için)
   - Return: DECIMAL(10,2) - saat cinsinden

### ✅ 7. ER Diyagramı (10 puan)

- Detaylı ER diyagramı `ER_Diagram.md` dosyasında
- Tüm tablolar ve ilişkiler açıklanmış
- İlişki tipleri belirtilmiş
- CASCADE ve RESTRICT delete kuralları açıklanmış

### ✅ 8. Özellikler

#### Kullanıcı Rolleri:
- **Admin**: Sistem yönetimi, istatistikler
- **User**: İlan arama, soru sorma, mesaj gönderme
- **FirmaSahibi**: İlan verme, sorulara cevap verme, mesajlaşma

#### Ana Özellikler:
- ✅ İlan verme (sadece Konut ve Bina kategorileri)
- ✅ İlan arama (fiyat, şehir, kategori, tarih filtreleri)
- ✅ Soru sorma (müşteriler satıcılara soru sorabilir)
- ✅ Mesajlaşma sistemi
- ✅ Fotoğraf yükleme desteği
- ✅ Admin paneli ve istatistikler

#### Özel Gereksinimler:
- ✅ Sadece Konut ve Bina kategorileri
- ✅ Müşteriler satıcılara soru sorabilir
- ✅ En az 10 farklı firma kayıtlı (seed data'da)

## Sunum İçin Hazırlık

### 1. ER Diyagramı Gösterimi
- `ER_Diagram.md` dosyasını açın
- SSMS'de Database Diagram oluşturun veya dokümantasyonu gösterin
- Tüm ilişkileri açıklayın

### 2. Stored Procedures Test
SSMS'de her bir SP'yi test edin:

```sql
-- SP1: İlan Arama
EXEC sp_GetAdsBySearch @City = 'İstanbul', @MinPrice = 1000000, @MaxPrice = 5000000;

-- SP2: Kullanıcı İlanları
EXEC sp_GetUserAds @UserId = 1;

-- SP3: İlan Detayları
EXEC sp_GetAdDetails @AdId = 1;

-- SP4: Kullanıcı Mesajları
EXEC sp_GetUserMessages @UserId = 1, @MessageType = 'All';

-- SP5: İstatistikler
EXEC sp_GetStatistics;
```

### 3. Triggers Test
```sql
-- Trigger 1: İlan güncelleme
UPDATE Ads SET Title = 'Yeni Başlık' WHERE AdId = 1;
SELECT UpdatedDate FROM Ads WHERE AdId = 1; -- Tarih güncellenmiş olmalı

-- Trigger 2: Fotoğraf ekleme
INSERT INTO Photos (AdId, PhotoPath, IsPrimary) VALUES (1, '/test.jpg', 0);
-- İlk fotoğraf otomatik primary olmalı

-- Trigger 3: Mesaj loglama
INSERT INTO Messages (SenderId, ReceiverId, AdId, Content) VALUES (1, 2, 1, 'Test');
SELECT * FROM MessageLogs; -- Log kaydı oluşmalı

-- Trigger 4: Kullanıcı silme engelleme
-- Aktif ilanı olan kullanıcıyı silmeye çalışın - hata vermeli
```

### 4. View Kullanımı
```sql
-- View'i sorgula
SELECT * FROM vw_ActiveAdsWithDetails;
```

Web arayüzünde: `/Admin/ViewUsage` sayfasını gösterin

### 5. Functions Test
```sql
-- Function 1: Kullanıcı toplam ilan değeri
SELECT dbo.fn_GetUserTotalAdValue(1) AS TotalValue;

-- Function 2: Şehre göre ilan sayısı
SELECT dbo.fn_GetAdCountByCity('İstanbul') AS AdCount;

-- Function 3: Ortalama cevap süresi
SELECT dbo.fn_GetAverageQuestionResponseTime(NULL) AS AvgResponseTime; -- Tüm kullanıcılar
SELECT dbo.fn_GetAverageQuestionResponseTime(1) AS AvgResponseTime; -- Belirli kullanıcı
```

## Proje Dosyaları

### SQL Scripts
- `Database/SahibindenDB.sql` - Ana veritabanı scripti (tüm nesneler)
- `Database/SeedSampleData.sql` - Örnek veri scripti

### Dokümantasyon
- `README.md` - Proje kurulum ve kullanım kılavuzu
- `ER_Diagram.md` - ER diyagramı açıklaması
- `PROJECT_SUMMARY.md` - Bu dosya

### Kod
- `Program.cs` - Uygulama giriş noktası
- `Models/` - Entity modelleri
- `Data/ApplicationDbContext.cs` - DbContext
- `Controllers/` - MVC Controller'lar
- `Views/` - Razor View'lar

## Toplam Puan Dağılımı

- ER Diyagramı: **10 puan**
- Stored Procedures (5 x 4): **20 puan**
- Triggers (4 x 4): **16 puan**
- View (1 x 2): **2 puan**
- Functions (3 x 2): **6 puan**
- **TOPLAM: 54 puan** (veritabanı nesneleri)

## Önemli Notlar

1. **Microsoft SQL Server zorunluluğu**: Proje sadece SQL Server kullanır
2. **Canlı sunum**: Tüm nesneleri çalıştırıp göstermeniz gerekiyor
3. **Dosya gönderimi**: Tüm dosyalar proje klasöründe
4. **Özgünlük**: Proje sıfırdan oluşturulmuştur

## Test Kullanıcıları

- **Admin**: admin / admin123
- **Firmalar**: firma1-firma10 / firma123

## Sonraki Adımlar

1. SQL Server'ı başlatın
2. `Database/SahibindenDB.sql` scriptini çalıştırın
3. `Database/SeedSampleData.sql` scriptini çalıştırın (opsiyonel - örnek veri için)
4. `appsettings.json`'daki connection string'i kontrol edin
5. `dotnet restore` ve `dotnet run` komutlarını çalıştırın
6. Tarayıcıda uygulamayı açın





