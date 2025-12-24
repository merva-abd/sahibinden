# Projeyi Çalıştırma Kılavuzu

## Gereksinimler

1. **.NET 8.0 SDK** - [İndir](https://dotnet.microsoft.com/download/dotnet/8.0)
2. **Microsoft SQL Server** (2019 veya üzeri) - [İndir](https://www.microsoft.com/sql-server/sql-server-downloads)
3. **SQL Server Management Studio (SSMS)** - [İndir](https://docs.microsoft.com/sql/ssms/download-sql-server-management-studio-ssms)

## Adım 1: .NET SDK Kontrolü

PowerShell veya Command Prompt'ta şu komutu çalıştırın:

```bash
dotnet --version
```

Eğer 8.0 veya üzeri bir versiyon görüyorsanız, devam edebilirsiniz. Değilse, yukarıdaki linkten indirin.

## Adım 2: SQL Server Veritabanını Oluşturma

1. **SQL Server Management Studio (SSMS)**'yi açın
2. SQL Server'a bağlanın (genellikle `localhost` veya `(localdb)\MSSQLLocalDB`)
3. `Database/SahibindenDB.sql` dosyasını SSMS'de açın
4. Tüm script'i seçin (Ctrl+A) ve çalıştırın (F5)
5. "Command(s) completed successfully" mesajını görmelisiniz
6. Object Explorer'da `SahibindenDB` veritabanının oluştuğunu kontrol edin

### Alternatif: SQL Server Express LocalDB Kullanıyorsanız

Eğer SQL Server Express LocalDB kullanıyorsanız, connection string'i şu şekilde değiştirin:

`appsettings.json` dosyasında:
```json
"DefaultConnection": "Server=(localdb)\\MSSQLLocalDB;Database=SahibindenDB;Trusted_Connection=True;TrustServerCertificate=True;"
```

## Adım 3: Örnek Veri Ekleme (Opsiyonel)

1. `Database/SeedSampleData.sql` dosyasını SSMS'de açın
2. Script'i çalıştırın (F5)
3. Bu, örnek ilanlar ve veriler ekleyecektir

## Adım 4: Connection String Kontrolü

`appsettings.json` dosyasındaki connection string'in doğru olduğundan emin olun:

```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=localhost;Database=SahibindenDB;Trusted_Connection=True;TrustServerCertificate=True;"
  }
}
```

**Not:** SQL Server instance adınız farklıysa (örneğin `SQLEXPRESS`), şu şekilde değiştirin:
```json
"Server=localhost\\SQLEXPRESS;Database=SahibindenDB;Trusted_Connection=True;TrustServerCertificate=True;"
```

## Adım 5: Projeyi Çalıştırma

### Yöntem 1: Terminal/Command Prompt ile

1. Proje klasörüne gidin:
```bash
cd "C:\Users\merva\OneDrive\Desktop\sahibinden_project"
```

2. NuGet paketlerini restore edin:
```bash
dotnet restore
```

3. Projeyi çalıştırın:
```bash
dotnet run
```

4. Terminal'de şuna benzer bir çıktı göreceksiniz:
```
info: Microsoft.Hosting.Lifetime[14]
      Now listening on: http://localhost:5000
      Now listening on: https://localhost:5001
```

5. Tarayıcınızda şu adrese gidin:
   - HTTP: `http://localhost:5000`
   - HTTPS: `https://localhost:5001`

### Yöntem 2: Visual Studio ile

1. Visual Studio 2022'yi açın
2. `File > Open > Project/Solution`
3. `SahibindenProject.csproj` dosyasını seçin
4. `F5` tuşuna basın veya `Debug > Start Debugging`

### Yöntem 3: Visual Studio Code ile

1. Visual Studio Code'u açın
2. Proje klasörünü açın
3. Terminal'de:
```bash
dotnet restore
dotnet run
```

## Adım 6: Uygulamayı Kullanma

### Test Kullanıcıları

**Admin:**
- Username: `admin`
- Password: `admin123`

**Firma Sahibi (10 adet):**
- Username: `firma1` - `firma10`
- Password: `firma123`

### İlk Kullanım

1. Ana sayfada son ilanları göreceksiniz
2. "Kayıt Ol" ile yeni kullanıcı oluşturabilirsiniz
3. "Giriş Yap" ile mevcut kullanıcılarla giriş yapabilirsiniz
4. Admin paneli için `admin` kullanıcısıyla giriş yapın

## Sorun Giderme

### Hata: "Cannot open database"

**Çözüm:** SQL Server'ın çalıştığından ve veritabanının oluşturulduğundan emin olun.

### Hata: "Login failed for user"

**Çözüm:** Connection string'deki authentication ayarlarını kontrol edin. Windows Authentication kullanıyorsanız `Trusted_Connection=True` olmalı.

### Hata: "A network-related or instance-specific error"

**Çözüm:** SQL Server instance adınızı kontrol edin. `localhost` yerine `localhost\\SQLEXPRESS` veya instance adınızı kullanın.

### Port Zaten Kullanılıyor

**Çözüm:** Farklı bir port kullanmak için `Properties/launchSettings.json` dosyasını düzenleyin veya şu komutu kullanın:
```bash
dotnet run --urls "http://localhost:5002"
```

## Veritabanı Nesnelerini Test Etme

SSMS'de şu komutları çalıştırarak tüm nesneleri test edebilirsiniz:

```sql
-- Stored Procedures
EXEC sp_GetStatistics;
EXEC sp_GetAdsBySearch @City = 'İstanbul';

-- View
SELECT * FROM vw_ActiveAdsWithDetails;

-- Functions
SELECT dbo.fn_GetAdCountByCity('İstanbul') AS AdCount;
SELECT dbo.fn_GetUserTotalAdValue(1) AS TotalValue;
```

## İyi Çalışmalar! 🚀
