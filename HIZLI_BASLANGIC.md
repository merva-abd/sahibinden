# Hızlı Başlangıç - Veritabanı Hatası Çözümü

## 🔴 MEVCUT HATA:
```
Cannot open database "SahibindenDB" requested by the login. The login failed.
```

## ✅ HIZLI ÇÖZÜM:

### 1. SQL Server Management Studio (SSMS) ile Veritabanını Oluşturun

**Adım 1:** SSMS'i açın ve SQL Server'a bağlanın
- Server name: `localhost` veya `localhost\SQLEXPRESS`
- Authentication: Windows Authentication

**Adım 2:** Veritabanı script'ini çalıştırın
1. `Database/SahibindenDB.sql` dosyasını SSMS'de açın
2. Tüm script'i seçin (Ctrl+A)
3. Execute (F5) yapın
4. "Command(s) completed successfully" mesajını bekleyin

**Adım 3:** Veritabanını kontrol edin
- Object Explorer'da "Databases" altında "SahibindenDB" görünmeli

### 2. Connection String'i Kontrol Edin

Eğer SQL Server Express kullanıyorsanız, `appsettings.json` dosyasını şu şekilde güncelleyin:

```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=localhost\\SQLEXPRESS;Database=SahibindenDB;Trusted_Connection=True;TrustServerCertificate=True;"
  }
}
```

### 3. Projeyi Tekrar Çalıştırın

```powershell
dotnet run
```

## 📋 KONTROL LİSTESİ:

- [ ] SQL Server çalışıyor mu? (SQL Server Configuration Manager'dan kontrol)
- [ ] SSMS ile SQL Server'a bağlanabiliyor musunuz?
- [ ] SahibindenDB.sql script'i çalıştırıldı mı?
- [ ] SahibindenDB veritabanı oluşturuldu mu?
- [ ] Connection string doğru mu?
- [ ] wwwroot klasörü var mı? (✅ Oluşturuldu)

## 🆘 HALA ÇALIŞMIYORSA:

1. **SQL Server instance adınızı bulun:**
   - SSMS'de bağlanırken gösterilen server name'i kullanın
   - Örnek: `localhost\SQLEXPRESS`, `DESKTOP-XXXXX\SQLEXPRESS`

2. **Connection string'i instance adınıza göre güncelleyin:**
   ```json
   "Server=YOUR_SERVER_NAME;Database=SahibindenDB;Trusted_Connection=True;TrustServerCertificate=True;"
   ```

3. **Alternatif: LocalDB kullanın** (SQL Server yüklü değilse):
   ```json
   "Server=(localdb)\\MSSQLLocalDB;Database=SahibindenDB;Trusted_Connection=True;TrustServerCertificate=True;"
   ```

## ✅ BAŞARILI OLURSA:

Tarayıcıda `http://localhost:5000` adresine gidin ve uygulamayı kullanın!





