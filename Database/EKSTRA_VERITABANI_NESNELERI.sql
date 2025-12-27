-- =============================================
-- EKSTRA VERİTABANI NESNELERİ
-- Bu dosya eksik saklı prosedürleri, triggerları ve fonksiyonları içerir
-- =============================================

USE SahibindenDB;
GO

-- =============================================
-- SAKLI PROSEDÜRLER (5. Prosedür)
-- =============================================

-- SP5: İlan Silme (Soft Delete)
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_DeleteAd]') AND type in (N'P'))
    DROP PROCEDURE [dbo].[sp_DeleteAd];
GO

CREATE PROCEDURE [dbo].[sp_DeleteAd]
    @AdId INT,
    @UserId INT
AS
BEGIN
    SET NOCOUNT ON;
    
    -- Kullanıcının bu ilanın sahibi olup olmadığını kontrol et
    IF EXISTS (SELECT 1 FROM Ads WHERE AdId = @AdId AND UserId = @UserId)
    BEGIN
        -- Soft delete: IsActive'i 0 yap
        UPDATE Ads 
        SET IsActive = 0, UpdatedDate = GETDATE()
        WHERE AdId = @AdId;
        
        SELECT 'Success' AS Result, 'İlan başarıyla silindi.' AS Message;
    END
    ELSE
    BEGIN
        SELECT 'Error' AS Result, 'Bu ilanı silme yetkiniz yok.' AS Message;
    END
END
GO

PRINT 'Saklı Prosedür eklendi: sp_DeleteAd';
GO


-- TRİGGERLAR (3. ve 4. Trigger)

-- TRG3: İlan Güncellendiğinde Otomatik Zaman Damgası
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[trg_UpdateAdTimestamp]') AND type in (N'TR'))
    DROP TRIGGER [dbo].[trg_UpdateAdTimestamp];
GO

CREATE TRIGGER [dbo].[trg_UpdateAdTimestamp]
ON [dbo].[Ads]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    
    -- İlan güncellendiğinde UpdatedDate'i otomatik güncelle
    UPDATE Ads
    SET UpdatedDate = GETDATE()
    FROM Ads a
    INNER JOIN inserted i ON a.AdId = i.AdId
    WHERE a.UpdatedDate IS NULL OR a.UpdatedDate < GETDATE();
END
GO

PRINT 'Trigger eklendi: trg_UpdateAdTimestamp';
GO

-- TRG4: Admin Kullanıcı Silme Koruması
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[trg_PreventAdminDelete]') AND type in (N'TR'))
    DROP TRIGGER [dbo].[trg_PreventAdminDelete];
GO

CREATE TRIGGER [dbo].[trg_PreventAdminDelete]
ON [dbo].[Users]
INSTEAD OF DELETE
AS
BEGIN
    SET NOCOUNT ON;
    
    -- Admin rolündeki kullanıcıların silinmesini engelle
    IF EXISTS (SELECT 1 FROM deleted WHERE Role = 'Admin')
    BEGIN
        RAISERROR ('Admin kullanıcıları silinemez!', 16, 1);
        ROLLBACK TRANSACTION;
    END
    ELSE
    BEGIN
        -- Admin değilse normal silme işlemini gerçekleştir
        DELETE FROM Users
        WHERE UserId IN (SELECT UserId FROM deleted WHERE Role != 'Admin');
    END
END
GO

PRINT 'Trigger eklendi: trg_PreventAdminDelete';
GO

-- =============================================
-- FONKSİYONLAR (3 Fonksiyon)
-- =============================================

-- FN1: İlan Fotoğraf Sayısını Getir
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[fn_GetAdPhotoCount]') AND type in (N'FN'))
    DROP FUNCTION [dbo].[fn_GetAdPhotoCount];
GO

CREATE FUNCTION [dbo].[fn_GetAdPhotoCount]
(
    @AdId INT
)
RETURNS INT
AS
BEGIN
    DECLARE @PhotoCount INT;
    
    -- İlanın toplam fotoğraf sayısını hesapla
    SELECT @PhotoCount = COUNT(*)
    FROM Photos
    WHERE AdId = @AdId;
    
    RETURN ISNULL(@PhotoCount, 0);
END
GO

PRINT 'Fonksiyon eklendi: fn_GetAdPhotoCount';
GO

-- FN2: Kullanıcının Aktif İlan Sayısını Getir
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[fn_GetUserAdCount]') AND type in (N'FN'))
    DROP FUNCTION [dbo].[fn_GetUserAdCount];
GO

CREATE FUNCTION [dbo].[fn_GetUserAdCount]
(
    @UserId INT
)
RETURNS INT
AS
BEGIN
    DECLARE @AdCount INT;
    
    -- Kullanıcının aktif ilan sayısını hesapla
    SELECT @AdCount = COUNT(*)
    FROM Ads
    WHERE UserId = @UserId AND IsActive = 1;
    
    RETURN ISNULL(@AdCount, 0);
END
GO

PRINT 'Fonksiyon eklendi: fn_GetUserAdCount';
GO

-- FN3: İlanın Yaşını Gün Olarak Hesapla
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[fn_CalculateAdAge]') AND type in (N'FN'))
    DROP FUNCTION [dbo].[fn_CalculateAdAge];
GO

CREATE FUNCTION [dbo].[fn_CalculateAdAge]
(
    @AdId INT
)
RETURNS INT
AS
BEGIN
    DECLARE @AdAge INT;
    
    -- İlanın kaç gün önce oluşturulduğunu hesapla
    SELECT @AdAge = DATEDIFF(DAY, CreatedDate, GETDATE())
    FROM Ads
    WHERE AdId = @AdId;
    
    RETURN ISNULL(@AdAge, 0);
END
GO

PRINT 'Fonksiyon eklendi: fn_CalculateAdAge';
GO

-- =============================================
-- TEST SORULARI
-- =============================================

PRINT '';
PRINT '========================================';
PRINT 'EKSTRA VERİTABANI NESNELERİ BAŞARIYLA EKLENDİ!';
PRINT '========================================';
PRINT '';
PRINT 'Toplam Eklenen:';
PRINT '- 1 Saklı Prosedür (sp_DeleteAd)';
PRINT '- 2 Trigger (trg_UpdateAdTimestamp, trg_PreventAdminDelete)';
PRINT '- 3 Fonksiyon (fn_GetAdPhotoCount, fn_GetUserAdCount, fn_CalculateAdAge)';
PRINT '';
PRINT 'Test Örnekleri:';
PRINT '1. Fonksiyon testi: SELECT dbo.fn_GetAdPhotoCount(1)';
PRINT '2. Fonksiyon testi: SELECT dbo.fn_GetUserAdCount(1)';
PRINT '3. Fonksiyon testi: SELECT dbo.fn_CalculateAdAge(1)';
PRINT '========================================';
GO

-- Fonksiyonları test et
PRINT '';
PRINT 'FONKSİYON TEST SONUÇLARI:';
PRINT '========================================';

-- İlk ilanın fotoğraf sayısı
DECLARE @PhotoCount INT = (SELECT dbo.fn_GetAdPhotoCount(1));
PRINT 'İlan 1 için fotoğraf sayısı: ' + CAST(@PhotoCount AS VARCHAR);

-- İlk kullanıcının aktif ilan sayısı
DECLARE @UserAdCount INT = (SELECT dbo.fn_GetUserAdCount(1));
PRINT 'Kullanıcı 1 için aktif ilan sayısı: ' + CAST(@UserAdCount AS VARCHAR);

-- İlk ilanın yaşı
DECLARE @AdAge INT = (SELECT dbo.fn_CalculateAdAge(1));
PRINT 'İlan 1 için yaş (gün): ' + CAST(@AdAge AS VARCHAR);

PRINT '========================================';
GO
