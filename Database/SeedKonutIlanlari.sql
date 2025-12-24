-- =============================================
-- Konut İlanları ve Fotoğrafları - Çekici Görseller
-- =============================================

USE SahibindenDB;
GO

-- Kategorileri ve kullanıcıları kontrol et
DECLARE @KonutCategoryId INT;
DECLARE @BinaCategoryId INT;
DECLARE @Firma1UserId INT;
DECLARE @Firma2UserId INT;
DECLARE @Firma3UserId INT;
DECLARE @Firma4UserId INT;
DECLARE @Firma5UserId INT;

SELECT @KonutCategoryId = CategoryId FROM Categories WHERE Name = 'Konut';
SELECT @BinaCategoryId = CategoryId FROM Categories WHERE Name = 'Bina';
SELECT @Firma1UserId = UserId FROM Users WHERE Username = 'firma1';
SELECT @Firma2UserId = UserId FROM Users WHERE Username = 'firma2';
SELECT @Firma3UserId = UserId FROM Users WHERE Username = 'firma3';
SELECT @Firma4UserId = UserId FROM Users WHERE Username = 'firma4';
SELECT @Firma5UserId = UserId FROM Users WHERE Username = 'firma5';

-- =============================================
-- İLAN 1: Lüks Villa - Deniz Manzaralı
-- =============================================
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = 'Lüks Villa - Deniz Manzaralı')
BEGIN
    DECLARE @VillaAdId INT;
    
    INSERT INTO Ads (Title, Description, Price, City, District, Address, CategoryId, UserId, CreatedDate, IsActive, ViewCount)
    VALUES (
        'Lüks Villa - Deniz Manzaralı',
        'Muhteşem deniz manzaralı, 5+2 villa. Geniş bahçe, havuz, jakuzi. Özel plaj erişimi. Modern mimari, kaliteli malzemeler. 3 katlı, 450 m² kapalı alan, 1200 m² bahçe. Otopark, güvenlik sistemi.',
        8500000.00,
        'Antalya',
        'Kemer',
        'Çamlıbel Mahallesi Villa Sokak No:45',
        @KonutCategoryId,
        @Firma1UserId,
        DATEADD(day, -2, GETDATE()),
        1,
        245
    );
    
    SET @VillaAdId = SCOPE_IDENTITY();
    
    -- Villa fotoğrafları (gerçek görseller için URL'ler)
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES 
        (@VillaAdId, 'https://images.unsplash.com/photo-1613977257363-707ba9348227?w=800', 'Villa dış görünüm - Deniz manzarası', 1, GETDATE()),
        (@VillaAdId, 'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800', 'Geniş salon - Modern dekorasyon', 0, GETDATE()),
        (@VillaAdId, 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=800', 'Havuz ve bahçe görünümü', 0, GETDATE()),
        (@VillaAdId, 'https://images.unsplash.com/photo-1600607687644-c7171b42498b?w=800', 'Master yatak odası', 0, GETDATE());
END
GO

-- =============================================
-- İLAN 2: Merkezde 3+1 Satılık Daire
-- =============================================
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = 'Merkezde 3+1 Satılık Daire')
BEGIN
    DECLARE @Daire1AdId INT;
    
    INSERT INTO Ads (Title, Description, Price, City, District, Address, CategoryId, UserId, CreatedDate, IsActive, ViewCount)
    VALUES (
        'Deniz Manzaralı Lüks 3+1 Daire',
        'Kadıköy''ün kalbinde, muhteşem deniz manzaralı, geniş ve ferah 3+1 daire. Modern mimari, kaliteli işçilik. Merkezi konumda, balkonu ve tüm konforlarıyla taşınmaya hazır.',
        2500000.00,
        'İstanbul',
        'Kadıköy',
        'Bağdat Caddesi No:123',
        @KonutCategoryId,
        @Firma2UserId,
        DATEADD(day, -5, GETDATE()),
        1,
        189
    );
    
    SET @Daire1AdId = SCOPE_IDENTITY();
    
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES 
        (@Daire1AdId, '/images/ads/kadikoy_deniz_manzarali_3plus1.png', 'Deniz Manzaralı Daire Dış Görünüm', 1, GETDATE()),
        (@Daire1AdId, 'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=800', 'Ferah mutfak', 0, GETDATE()),
        (@Daire1AdId, 'https://images.unsplash.com/photo-1631889993954-35bb69a4d4df?w=800', 'Yatak odası', 0, GETDATE()),
        (@Daire1AdId, 'https://images.unsplash.com/photo-1616486338812-3dadae4b4ace?w=800', 'Balkon manzarası', 0, GETDATE());
END
GO

-- =============================================
-- İLAN 3: Bahçeli Müstakil Ev
-- =============================================
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = '2+1 Bahçeli Müstakil Ev')
BEGIN
    DECLARE @Ev1AdId INT;
    
    INSERT INTO Ads (Title, Description, Price, City, District, Address, CategoryId, UserId, CreatedDate, IsActive, ViewCount)
    VALUES (
        '2+1 Bahçeli Müstakil Ev',
        'Şehir dışında, sakin bir bölgede bahçeli müstakil ev. Geniş bahçe, garaj, depo. Doğa içinde huzurlu yaşam. 2+1, 150 m² kapalı, 500 m² bahçe.',
        1200000.00,
        'Bursa',
        'Nilüfer',
        'Görükle Mahallesi Ev Sokak No:12',
        @KonutCategoryId,
        @Firma3UserId,
        DATEADD(day, -3, GETDATE()),
        1,
        156
    );
    
    SET @Ev1AdId = SCOPE_IDENTITY();
    
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES 
        (@Ev1AdId, 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800', 'Müstakil ev dış görünüm', 1, GETDATE()),
        (@Ev1AdId, 'https://images.unsplash.com/photo-1600607687920-4e2a09cf159d?w=800', 'Geniş bahçe', 0, GETDATE()),
        (@Ev1AdId, 'https://images.unsplash.com/photo-1600566753190-17f0baa2a6c3?w=800', 'Rahat salon', 0, GETDATE());
END
GO

-- =============================================
-- İLAN 4: Yeni Yapı Apartman Dairesi
-- =============================================
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = 'Apartman Dairesi - Yeni Yapı')
BEGIN
    DECLARE @Daire2AdId INT;
    
    INSERT INTO Ads (Title, Description, Price, City, District, Address, CategoryId, UserId, CreatedDate, IsActive, ViewCount)
    VALUES (
        'Apartman Dairesi - Yeni Yapı',
        'Yeni yapılmış, 2+1 daire. Modern tasarım, kaliteli malzemeler. Site içinde çocuk oyun alanı, otopark. 100 m², 5. kat, manzaralı.',
        1800000.00,
        'İzmir',
        'Bornova',
        'Erzene Mahallesi Yeni Sokak No:34',
        @KonutCategoryId,
        @Firma4UserId,
        DATEADD(day, -1, GETDATE()),
        1,
        98
    );
    
    SET @Daire2AdId = SCOPE_IDENTITY();
    
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES 
        (@Daire2AdId, 'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=800', 'Modern daire girişi', 1, GETDATE()),
        (@Daire2AdId, 'https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?w=800', 'Aydınlık salon', 0, GETDATE()),
        (@Daire2AdId, 'https://images.unsplash.com/photo-1600607688969-a5d73b0e5c0a?w=800', 'Şık mutfak', 0, GETDATE());
END
GO

-- =============================================
-- İLAN 5: Lüks Penthouse
-- =============================================
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = 'Lüks Penthouse - Şehir Manzaralı')
BEGIN
    DECLARE @PenthouseAdId INT;
    
    INSERT INTO Ads (Title, Description, Price, City, District, Address, CategoryId, UserId, CreatedDate, IsActive, ViewCount)
    VALUES (
        'Lüks Penthouse - Şehir Manzaralı',
        'Şehir merkezinde lüks penthouse. 360 derece manzara, teras, jakuzi. 4+2, 300 m², en üst kat. Premium malzemeler, akıllı ev sistemi.',
        12000000.00,
        'İstanbul',
        'Beşiktaş',
        'Levent Mahallesi Lüks Sokak No:1',
        @KonutCategoryId,
        @Firma1UserId,
        DATEADD(day, -4, GETDATE()),
        1,
        312
    );
    
    SET @PenthouseAdId = SCOPE_IDENTITY();
    
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES 
        (@PenthouseAdId, 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=800', 'Penthouse teras manzarası', 1, GETDATE()),
        (@PenthouseAdId, 'https://images.unsplash.com/photo-1600607687644-c7171b42498b?w=800', 'Lüks salon', 0, GETDATE()),
        (@PenthouseAdId, 'https://images.unsplash.com/photo-1600607687920-4e2a09cf159d?w=800', 'Teras jakuzi', 0, GETDATE()),
        (@PenthouseAdId, 'https://images.unsplash.com/photo-1600566753190-17f0baa2a6c3?w=800', 'Master suite', 0, GETDATE());
END
GO

-- =============================================
-- İLAN 6: Aile Evi - Geniş Bahçe
-- =============================================
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = 'Aile Evi - Geniş Bahçeli')
BEGIN
    DECLARE @AileEviAdId INT;
    
    INSERT INTO Ads (Title, Description, Price, City, District, Address, CategoryId, UserId, CreatedDate, IsActive, ViewCount)
    VALUES (
        'Aile Evi - Geniş Bahçeli',
        'Aileler için ideal, 4+2 müstakil ev. Geniş bahçe, oyun alanı, havuz. Çocuklu aileler için mükemmel. 200 m² kapalı, 800 m² bahçe.',
        3200000.00,
        'Ankara',
        'Çankaya',
        'Bahçelievler Mahallesi Aile Sokak No:56',
        @KonutCategoryId,
        @Firma2UserId,
        DATEADD(day, -6, GETDATE()),
        1,
        201
    );
    
    SET @AileEviAdId = SCOPE_IDENTITY();
    
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES 
        (@AileEviAdId, 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800', 'Aile evi dış görünüm', 1, GETDATE()),
        (@AileEviAdId, 'https://images.unsplash.com/photo-1600607687920-4e2a09cf159d?w=800', 'Geniş bahçe ve havuz', 0, GETDATE()),
        (@AileEviAdId, 'https://images.unsplash.com/photo-1600566753190-17f0baa2a6c3?w=800', 'Sıcak salon', 0, GETDATE()),
        (@AileEviAdId, 'https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?w=800', 'Çocuk odası', 0, GETDATE());
END
GO

-- =============================================
-- İLAN 7: Stüdyo Daire - Öğrenci İçin
-- =============================================
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = 'Stüdyo Daire - Öğrenci İçin İdeal')
BEGIN
    DECLARE @StudyoAdId INT;
    
    INSERT INTO Ads (Title, Description, Price, City, District, Address, CategoryId, UserId, CreatedDate, IsActive, ViewCount)
    VALUES (
        'Stüdyo Daire - Öğrenci İçin İdeal',
        'Üniversite yakınında stüdyo daire. Modern, ferah, eşyalı. Öğrenciler için ideal. 35 m², 2. kat, asansörlü.',
        450000.00,
        'İstanbul',
        'Şişli',
        'Mecidiyeköy Mahallesi Öğrenci Sokak No:78',
        @KonutCategoryId,
        @Firma3UserId,
        DATEADD(day, -7, GETDATE()),
        1,
        167
    );
    
    SET @StudyoAdId = SCOPE_IDENTITY();
    
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES 
        (@StudyoAdId, 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=800', 'Modern stüdyo görünümü', 1, GETDATE()),
        (@StudyoAdId, 'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=800', 'Kompakt mutfak', 0, GETDATE());
END
GO

-- =============================================
-- İLAN 8: Deniz Kenarı Villa
-- =============================================
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = 'Deniz Kenarı Villa - Muhteşem Manzara')
BEGIN
    DECLARE @DenizVillaAdId INT;
    
    INSERT INTO Ads (Title, Description, Price, City, District, Address, CategoryId, UserId, CreatedDate, IsActive, ViewCount)
    VALUES (
        'Deniz Kenarı Villa - Muhteşem Manzara',
        'Denize sıfır villa. Özel plaj, havuz, tekne bağlama yeri. 6+3, 500 m² kapalı, 1500 m² bahçe. Yatırım için mükemmel.',
        15000000.00,
        'Muğla',
        'Bodrum',
        'Yalı Mahallesi Deniz Sokak No:99',
        @KonutCategoryId,
        @Firma1UserId,
        DATEADD(day, -8, GETDATE()),
        1,
        423
    );
    
    SET @DenizVillaAdId = SCOPE_IDENTITY();
    
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES 
        (@DenizVillaAdId, 'https://images.unsplash.com/photo-1613977257363-707ba9348227?w=800', 'Deniz kenarı villa', 1, GETDATE()),
        (@DenizVillaAdId, 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=800', 'Özel plaj ve havuz', 0, GETDATE()),
        (@DenizVillaAdId, 'https://images.unsplash.com/photo-1600607687644-c7171b42498b?w=800', 'Lüks iç mekan', 0, GETDATE()),
        (@DenizVillaAdId, 'https://images.unsplash.com/photo-1600607687920-4e2a09cf159d?w=800', 'Teras manzarası', 0, GETDATE());
END
GO

-- =============================================
-- İLAN 9: Şehir Merkezi Loft
-- =============================================
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = 'Şehir Merkezi Loft Daire')
BEGIN
    DECLARE @LoftAdId INT;
    
    INSERT INTO Ads (Title, Description, Price, City, District, Address, CategoryId, UserId, CreatedDate, IsActive, ViewCount)
    VALUES (
        'Şehir Merkezi Loft Daire',
        'Eski fabrika binasından dönüştürülmüş loft daire. Yüksek tavan, açık plan, modern dekorasyon. Genç profesyoneller için ideal. 150 m², 2. kat.',
        3200000.00,
        'İstanbul',
        'Beyoğlu',
        'Galata Mahallesi Loft Sokak No:23',
        @KonutCategoryId,
        @Firma4UserId,
        DATEADD(day, -9, GETDATE()),
        1,
        178
    );
    
    SET @LoftAdId = SCOPE_IDENTITY();
    
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES 
        (@LoftAdId, 'https://images.unsplash.com/photo-1600566753190-17f0baa2a6c3?w=800', 'Loft açık plan', 1, GETDATE()),
        (@LoftAdId, 'https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?w=800', 'Yüksek tavanlı salon', 0, GETDATE()),
        (@LoftAdId, 'https://images.unsplash.com/photo-1600607687920-4e2a09cf159d?w=800', 'Modern mutfak', 0, GETDATE());
END
GO

-- =============================================
-- İLAN 10: Klasik Osmanlı Evi
-- =============================================
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = 'Restore Edilmiş Klasik Osmanlı Evi')
BEGIN
    DECLARE @OsmanliEviAdId INT;
    
    INSERT INTO Ads (Title, Description, Price, City, District, Address, CategoryId, UserId, CreatedDate, IsActive, ViewCount)
    VALUES (
        'Restore Edilmiş Klasik Osmanlı Evi',
        'Tarihi Osmanlı evi, restore edilmiş. Klasik mimari, modern konfor. Avlu, bahçe, tarihi dokusu korunmuş. 3+1, 180 m².',
        4500000.00,
        'Bursa',
        'Osmangazi',
        'Tarihi Mahalle Klasik Sokak No:11',
        @KonutCategoryId,
        @Firma5UserId,
        DATEADD(day, -10, GETDATE()),
        1,
        234
    );
    
    SET @OsmanliEviAdId = SCOPE_IDENTITY();
    
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES 
        (@OsmanliEviAdId, 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800', 'Klasik Osmanlı evi dış görünüm', 1, GETDATE()),
        (@OsmanliEviAdId, 'https://images.unsplash.com/photo-1600566753190-17f0baa2a6c3?w=800', 'Tarihi avlu', 0, GETDATE()),
        (@OsmanliEviAdId, 'https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?w=800', 'Restore edilmiş iç mekan', 0, GETDATE());
END
GO

PRINT '========================================';
PRINT 'Konut İlanları Başarıyla Eklendi!';
PRINT 'Toplam 10 adet çekici konut ilanı';
PRINT 'Her ilan için görsel fotoğraflar eklendi';
PRINT '========================================';
GO

