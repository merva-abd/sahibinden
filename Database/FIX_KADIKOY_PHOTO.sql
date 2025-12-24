-- =============================================
-- KADIKÖY İLANINI VE FOTOĞRAFINI GÜNCELLE
-- Bu script mevcut Kadıköy ilanını bulur ve 
-- yüklediğiniz yeni fotoğraf ile günceller.
-- =============================================

USE SahibindenDB;
GO

PRINT 'Kadıköy ilanı güncelleniyor...';

DECLARE @TargetAdId INT;

-- Kadıköy'deki 3+1 daireyi bul (başlık veya açıklama üzerinden)
SELECT TOP 1 @TargetAdId = AdId 
FROM Ads 
WHERE District = 'Kadıköy' 
AND (Title LIKE '%3+1%' OR Description LIKE '%3+1%' OR Title = 'Merkezde 3+1 Satılık Daire');

IF @TargetAdId IS NOT NULL
BEGIN
    -- 1. İlan Başlığını ve Açıklamasını Güncelle
    UPDATE Ads SET 
        Title = 'Deniz Manzaralı Lüks 3+1 Daire',
        Description = 'Kadıköy''ün kalbinde, muhteşem deniz manzaralı, geniş ve ferah 3+1 daire. Modern mimari, kaliteli işçilik. Merkezi konumda, balkonu ve tüm konforlarıyla taşınmaya hazır.'
    WHERE AdId = @TargetAdId;

    PRINT 'İlan bilgileri güncellendi (ID: ' + CAST(@TargetAdId AS VARCHAR) + ')';

    -- 2. Mevcut fotoğrafların "Primary" (Ana) özelliğini kaldır
    UPDATE Photos SET IsPrimary = 0 WHERE AdId = @TargetAdId;

    -- 3. Yeni fotoğrafı ekle veya mevcutsa güncelle
    -- Eğer bu yol ile bir fotoğraf zaten varsa onu güncelle, yoksa yeni ekle
    IF EXISTS (SELECT * FROM Photos WHERE AdId = @TargetAdId AND PhotoPath = '/images/ads/kadikoy_deniz_manzarali_3plus1.png')
    BEGIN
        UPDATE Photos SET IsPrimary = 1, AltText = 'Deniz Manzaralı Daire' 
        WHERE AdId = @TargetAdId AND PhotoPath = '/images/ads/kadikoy_deniz_manzarali_3plus1.png';
    END
    ELSE
    BEGIN
        INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
        VALUES (@TargetAdId, '/images/ads/kadikoy_deniz_manzarali_3plus1.png', 'Deniz Manzaralı Daire', 1, GETDATE());
    END

    PRINT 'Fotoğraf başarıyla güncellendi.';
END
ELSE
BEGIN
    PRINT 'HATA: Kadıköy ilan kaydı bulunamadı! Lütfen önce SeedTumKonutIlanlari.sql dosyasını çalıştırın.';
END
GO

-- Sonuç Kontrolü
SELECT a.AdId, a.Title, a.District, p.PhotoPath 
FROM Ads a 
JOIN Photos p ON a.AdId = p.AdId 
WHERE a.AdId = (SELECT TOP 1 AdId FROM Ads WHERE Title = 'Deniz Manzaralı Lüks 3+1 Daire');
GO
