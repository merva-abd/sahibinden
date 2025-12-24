# Veritabanı Kurulum Rehberi

## SORUN: "Cannot open database 'SahibindenDB'"

Bu hata, veritabanının henüz oluşturulmadığını veya SQL Server'a erişim sorunu olduğunu gösterir.

## ÇÖZÜM ADIMLARI:

### ADIM 1: SQL Server'ın Çalıştığını Kontrol Edin

1. **SQL Server Configuration Manager**'ı açın
2. **SQL Server Services** bölümüne gidin
3. **SQL Server (MSSQLSERVER)** veya **SQL Server (SQLEXPRESS)** servisinin **Running** olduğundan emin olun
4. Eğer durdurulmuşsa, sağ tıklayıp **Start** yapın

### ADIM 2: SQL Server Management Studio (SSMS) ile Veritabanını Oluşturun

1. **SQL Server Management Studio**'yu açın
2. **Server name** alanına şunlardan birini yazın:
   - `localhost` (varsayılan instance için)
   - `localhost\SQLEXPRESS` (SQL Express için)
   - `(localdb)\MSSQLLocalDB` (LocalDB için)
3. **Authentication**: **Windows Authentication** seçin
4. **Connect** butonuna tıklayın

### ADIM 3: Veritabanı Script'ini Çalıştırın

1. SSMS'de **File > Open > File** menüsünden
2. `Database/SahibindenDB.sql` dosyasını açın
3. Tüm script'i seçin (Ctrl+A)
4. **Execute** butonuna tıklayın veya **F5** tuşuna basın
5. "Command(s) completed successfully" mesajını görmelisiniz

### ADIM 4: Connection String'i Kontrol Edin

Eğer SQL Server Express kullanıyorsanız, `appsettings.json` dosyasını şu şekilde güncelleyin:

```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=localhost\\SQLEXPRESS;Database=SahibindenDB;Trusted_Connection=True;TrustServerCertificate=True;"
  }
}
```

Eğer LocalDB kullanıyorsanız:

```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=(localdb)\\MSSQLLocalDB;Database=SahibindenDB;Trusted_Connection=True;TrustServerCertificate=True;"
  }
}
```

### ADIM 5: Veritabanının Oluşturulduğunu Kontrol Edin

SSMS'de:
1. **Object Explorer**'da **Databases** klasörünü genişletin
2. **SahibindenDB** veritabanını görmelisiniz
3. Genişletip tabloları kontrol edin:
   - Users
   - Categories
   - Ads
   - Photos
   - Messages
   - Questions

## ALTERNATİF: SQL Server Express LocalDB Kullanımı

Eğer SQL Server yüklü değilse, LocalDB kullanabilirsiniz:

1. Visual Studio Installer'dan **.NET Desktop Development** workload'unu yükleyin (LocalDB içerir)
2. Connection string'i şu şekilde değiştirin:
   ```
   Server=(localdb)\MSSQLLocalDB;Database=SahibindenDB;Trusted_Connection=True;TrustServerCertificate=True;
   ```

## HATA MESAJLARI VE ÇÖZÜMLERİ

### "Login failed for user"
- Windows Authentication kullanıldığından emin olun
- SQL Server'da Windows Authentication'ın etkin olduğunu kontrol edin

### "A network-related or instance-specific error"
- SQL Server instance adınızı kontrol edin
- Server name'i doğru yazdığınızdan emin olun

### "Cannot open database"
- Veritabanının oluşturulduğundan emin olun
- Connection string'deki database adının doğru olduğunu kontrol edin





