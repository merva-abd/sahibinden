-- =============================================
-- Admin Kullanıcı Kontrol ve Oluşturma Script'i
-- =============================================

USE SahibindenDB;
GO

-- Mevcut admin kullanıcısını kontrol et
SELECT * FROM Users WHERE Username = 'admin' OR Role = 'Admin';
GO

-- Eğer admin kullanıcısı yoksa oluştur
IF NOT EXISTS (SELECT * FROM Users WHERE Username = 'admin')
BEGIN
    INSERT INTO Users (Username, Email, Password, Role, FullName, IsActive)
    VALUES ('admin', 'admin@sahibinden.com', 'admin123', 'Admin', 'System Administrator', 1);
    PRINT 'Admin kullanıcısı oluşturuldu!';
    PRINT 'Kullanıcı Adı: admin';
    PRINT 'Şifre: admin123';
END
ELSE
BEGIN
    PRINT 'Admin kullanıcısı zaten mevcut.';
    -- Admin kullanıcısının şifresini sıfırla
    UPDATE Users 
    SET Password = 'admin123', IsActive = 1 
    WHERE Username = 'admin';
    PRINT 'Admin şifresi sıfırlandı: admin123';
END
GO

-- Tüm kullanıcıları listele
SELECT UserId, Username, Email, Role, IsActive FROM Users;
GO





