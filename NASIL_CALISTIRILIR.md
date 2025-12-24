# Projeyi Çalıştırma Kılavuzu

## ✅ ÖN HAZIRLIK (Sadece İlk Kez)

### 1. Veritabanını Oluşturun (Sadece İlk Kez)
- SSMS'i açın
- Server: `الحيناوية\SQL2022` ile bağlanın
- `Database/SahibindenDB.sql` dosyasını açıp çalıştırın (F5)
- Veritabanı oluşturuldu!

### 2. Admin Kullanıcısını Kontrol Edin (Gerekirse)
- SSMS'de `Database/TEST_ADMIN_LOGIN.sql` dosyasını çalıştırın
- Admin kullanıcısı hazır!

---

## 🚀 PROJEYİ ÇALIŞTIRMA (Her Seferinde)

### YÖNTEM 1: PowerShell/Command Prompt (Önerilen)

1. **PowerShell veya Command Prompt'u açın**

2. **Proje klasörüne gidin:**
   ```powershell
   cd "C:\Users\merva\OneDrive\Desktop\sahibinden_project"
   ```

3. **Projeyi çalıştırın:**
   ```powershell
   dotnet run
   ```

4. **Tarayıcıda açın:**
   - Terminal'de şu mesajı göreceksiniz:
     ```
     Now listening on: http://localhost:5000
     ```
   - Tarayıcınızda şu adrese gidin:
     ```
     http://localhost:5000
     ```

### YÖNTEM 2: Visual Studio

1. **Visual Studio 2022'yi açın**
2. **File > Open > Project/Solution**
3. **`SahibindenProject.csproj` dosyasını seçin**
4. **F5 tuşuna basın** veya **Debug > Start Debugging**

### YÖNTEM 3: Visual Studio Code

1. **VS Code'u açın**
2. **File > Open Folder**
3. **Proje klasörünü seçin**
4. **Terminal'de:**
   ```bash
   dotnet run
   ```

---

## 🛑 PROJEYİ DURDURMA

- **PowerShell/Command Prompt'ta:** `Ctrl+C` tuşlarına basın
- **Visual Studio'da:** Stop Debugging butonuna basın (veya Shift+F5)

---

## 🔄 PROJEYİ YENİDEN BAŞLATMA

Kod değişikliği yaptıysanız:

1. **Projeyi durdurun** (Ctrl+C)
2. **Tekrar çalıştırın:**
   ```powershell
   dotnet run
   ```

---

## 🌐 TARAYICIDA KULLANIM

### Giriş Bilgileri:
- **Admin:** 
  - Kullanıcı Adı: `admin`
  - Şifre: `admin123`

- **Firma Sahibi:**
  - Kullanıcı Adı: `firma1` (firma1-firma10)
  - Şifre: `firma123`

### Ana Özellikler:
- ✅ Ana Sayfa - Son ilanlar
- ✅ İlan Ara - Filtreleme
- ✅ İlan Ver - Yeni ilan ekleme
- ✅ Mesajlarım - Mesajlaşma
- ✅ Admin Panel - İstatistikler (sadece admin)

---

## ❌ SORUN GİDERME

### Hata: "Cannot open database"
**Çözüm:** Veritabanını oluşturun (Yukarıdaki ÖN HAZIRLIK bölümüne bakın)

### Hata: "Port already in use"
**Çözüm:** Farklı port kullanın:
```powershell
dotnet run --urls "http://localhost:5002"
```

### Hata: "Login failed"
**Çözüm:** 
- SSMS'de `Database/TEST_ADMIN_LOGIN.sql` dosyasını çalıştırın
- Admin kullanıcısını kontrol edin

### Proje çalışmıyor
**Çözüm:**
```powershell
# Paketleri yeniden yükle
dotnet restore

# Projeyi temizle ve yeniden build et
dotnet clean
dotnet build

# Çalıştır
dotnet run
```

---

## 📝 HIZLI KOMUTLAR

```powershell
# Projeyi çalıştır
dotnet run

# Projeyi build et (çalıştırmadan)
dotnet build

# Paketleri yükle
dotnet restore

# Projeyi temizle
dotnet clean
```

---

## ✅ BAŞARILI ÇALIŞMA KONTROLÜ

Proje başarıyla çalıştığında terminal'de şunu görmelisiniz:

```
info: Microsoft.Hosting.Lifetime[14]
      Now listening on: http://localhost:5000
info: Microsoft.Hosting.Lifetime[0]
      Application started. Press Ctrl+C to shut down.
```

Tarayıcıda `http://localhost:5000` adresine gittiğinizde ana sayfayı görmelisiniz!

---

## 🎯 ÖZET

1. ✅ Veritabanı oluşturuldu (ilk kez)
2. ✅ `dotnet run` komutu ile proje çalıştırıldı
3. ✅ Tarayıcıda `http://localhost:5000` açıldı
4. ✅ Admin ile giriş yapıldı (`admin` / `admin123`)

**İYİ ÇALIŞMALAR! 🚀**





