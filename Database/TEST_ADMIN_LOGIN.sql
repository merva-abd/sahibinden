-- =============================================
-- Admin Login Test Script
-- Bu script admin kullanıcısının giriş bilgilerini test eder
-- =============================================

USE SahibindenDB;
GO

-- Admin kullanıcısını detaylı kontrol et
SELECT 
    UserId,
    Username,
    Email,
    Password,
    Role,
    IsActive,
    -- String uzunlukları
    LEN(Username) AS UsernameLength,
    LEN(Password) AS PasswordLength,
    -- ASCII değerleri (gizli karakterler için)
    ASCII(SUBSTRING(Username, 1, 1)) AS FirstCharASCII,
    ASCII(SUBSTRING(Password, 1, 1)) AS FirstPassASCII
FROM Users 
WHERE Username = 'admin' OR Role = 'Admin';
GO

-- Admin kullanıcısını kesin olarak güncelle
-- Tüm boşlukları temizle ve değerleri kesin olarak ayarla
UPDATE Users 
SET 
    Username = 'admin',
    Password = 'admin123',
    Email = 'admin@sahibinden.com',
    Role = 'Admin',
    IsActive = 1
WHERE UserId = 1 OR Username = 'admin';
GO

-- Güncelleme sonrası kontrol
SELECT 
    UserId,
    Username,
    Password,
    Role,
    IsActive,
    'Kullanıcı Adı: ' + Username + ' | Şifre: ' + Password AS LoginInfo
FROM Users 
WHERE Username = 'admin';
GO

PRINT '========================================';
PRINT 'ADMIN GİRİŞ BİLGİLERİ:';
PRINT 'Kullanıcı Adı: admin';
PRINT 'Şifre: admin123';
PRINT '========================================';
GO





