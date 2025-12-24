-- =============================================
-- TÜM KONUT İLANLARI VE FOTOĞRAFLARI
-- Bu script tüm konut ilanlarını ve fotoğraflarını ekler
-- =============================================

USE SahibindenDB;
GO

-- Mevcut ilanları temizle (opsiyonel - sadece test için)
-- DELETE FROM Photos WHERE AdId IN (SELECT AdId FROM Ads WHERE CategoryId = (SELECT CategoryId FROM Categories WHERE Name = 'Konut'));
-- DELETE FROM Ads WHERE CategoryId = (SELECT CategoryId FROM Categories WHERE Name = 'Konut');
-- GO

-- Kategorileri ve kullanıcıları al
DECLARE @KonutCategoryId INT;
DECLARE @Firma1UserId INT;
DECLARE @Firma2UserId INT;
DECLARE @Firma3UserId INT;
DECLARE @Firma4UserId INT;
DECLARE @Firma5UserId INT;
DECLARE @Firma6UserId INT;
DECLARE @Firma7UserId INT;
DECLARE @Firma8UserId INT;
DECLARE @Firma9UserId INT;
DECLARE @Firma10UserId INT;

SELECT @KonutCategoryId = CategoryId FROM Categories WHERE Name = 'Konut';
SELECT @Firma1UserId = UserId FROM Users WHERE Username = 'firma1';
SELECT @Firma2UserId = UserId FROM Users WHERE Username = 'firma2';
SELECT @Firma3UserId = UserId FROM Users WHERE Username = 'firma3';
SELECT @Firma4UserId = UserId FROM Users WHERE Username = 'firma4';
SELECT @Firma5UserId = UserId FROM Users WHERE Username = 'firma5';
SELECT @Firma6UserId = UserId FROM Users WHERE Username = 'firma6';
SELECT @Firma7UserId = UserId FROM Users WHERE Username = 'firma7';
SELECT @Firma8UserId = UserId FROM Users WHERE Username = 'firma8';
SELECT @Firma9UserId = UserId FROM Users WHERE Username = 'firma9';
SELECT @Firma10UserId = UserId FROM Users WHERE Username = 'firma10';

DECLARE @NewAdId INT;

-- =============================================
-- İLAN 1: Lüks Villa - Deniz Manzaralı
-- =============================================
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = 'Lüks Villa - Deniz Manzaralı' AND City = 'Antalya')
BEGIN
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
    
    SET @NewAdId = SCOPE_IDENTITY();
    
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES 
        (@NewAdId, 'https://images.unsplash.com/photo-1613977257363-707ba9348227?w=800', 'Villa dış görünüm - Deniz manzarası', 1, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800', 'Geniş salon - Modern dekorasyon', 0, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=800', 'Havuz ve bahçe görünümü', 0, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1600607687644-c7171b42498b?w=800', 'Master yatak odası', 0, GETDATE());
END
GO

-- =============================================
-- İLAN 2: Merkezde 3+1 Satılık Daire
-- =============================================
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = 'Merkezde 3+1 Satılık Daire' AND City = 'İstanbul' AND District = 'Kadıköy')
BEGIN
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
    
    SET @NewAdId = SCOPE_IDENTITY();
    
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES 
        (@NewAdId, '/images/ads/kadikoy_deniz_manzarali_3plus1.png', 'Deniz Manzaralı Daire Dış Görünüm', 1, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=800', 'Ferah mutfak', 0, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1631889993954-35bb69a4d4df?w=800', 'Yatak odası', 0, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1616486338812-3dadae4b4ace?w=800', 'Balkon manzarası', 0, GETDATE());
END
GO

-- =============================================
-- İLAN 3: Bahçeli Müstakil Ev
-- =============================================
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = '2+1 Bahçeli Müstakil Ev' AND City = 'Bursa')
BEGIN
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
    
    SET @NewAdId = SCOPE_IDENTITY();
    
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES 
        (@NewAdId, 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800', 'Müstakil ev dış görünüm', 1, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1600607687920-4e2a09cf159d?w=800', 'Geniş bahçe', 0, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1600566753190-17f0baa2a6c3?w=800', 'Rahat salon', 0, GETDATE());
END
GO

-- =============================================
-- İLAN 4: Yeni Yapı Apartman Dairesi
-- =============================================
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = 'Apartman Dairesi - Yeni Yapı' AND City = 'İzmir')
BEGIN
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
    
    SET @NewAdId = SCOPE_IDENTITY();
    
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES 
        (@NewAdId, 'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=800', 'Modern daire girişi', 1, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?w=800', 'Aydınlık salon', 0, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1600607688969-a5d73b0e5c0a?w=800', 'Şık mutfak', 0, GETDATE());
END
GO

-- =============================================
-- İLAN 5: Lüks Penthouse
-- =============================================
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = 'Lüks Penthouse - Şehir Manzaralı' AND City = 'İstanbul' AND District = 'Beşiktaş')
BEGIN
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
    
    SET @NewAdId = SCOPE_IDENTITY();
    
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES 
        (@NewAdId, 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=800', 'Penthouse teras manzarası', 1, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1600607687644-c7171b42498b?w=800', 'Lüks salon', 0, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1600607687920-4e2a09cf159d?w=800', 'Teras jakuzi', 0, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1600566753190-17f0baa2a6c3?w=800', 'Master suite', 0, GETDATE());
END
GO

-- =============================================
-- İLAN 6: Aile Evi - Geniş Bahçe
-- =============================================
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = 'Aile Evi - Geniş Bahçeli' AND City = 'Ankara')
BEGIN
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
    
    SET @NewAdId = SCOPE_IDENTITY();
    
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES 
        (@NewAdId, 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800', 'Aile evi dış görünüm', 1, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1600607687920-4e2a09cf159d?w=800', 'Geniş bahçe ve havuz', 0, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1600566753190-17f0baa2a6c3?w=800', 'Sıcak salon', 0, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?w=800', 'Çocuk odası', 0, GETDATE());
END
GO

-- =============================================
-- İLAN 7: Stüdyo Daire - Öğrenci İçin
-- =============================================
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = 'Stüdyo Daire - Öğrenci İçin İdeal' AND City = 'İstanbul' AND District = 'Şişli')
BEGIN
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
    
    SET @NewAdId = SCOPE_IDENTITY();
    
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES 
        (@NewAdId, 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=800', 'Modern stüdyo görünümü', 1, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=800', 'Kompakt mutfak', 0, GETDATE());
END
GO

-- =============================================
-- İLAN 8: Deniz Kenarı Villa
-- =============================================
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = 'Deniz Kenarı Villa - Muhteşem Manzara' AND City = 'Muğla')
BEGIN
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
    
    SET @NewAdId = SCOPE_IDENTITY();
    
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES 
        (@NewAdId, 'https://images.unsplash.com/photo-1613977257363-707ba9348227?w=800', 'Deniz kenarı villa', 1, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=800', 'Özel plaj ve havuz', 0, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1600607687644-c7171b42498b?w=800', 'Lüks iç mekan', 0, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1600607687920-4e2a09cf159d?w=800', 'Teras manzarası', 0, GETDATE());
END
GO

-- =============================================
-- İLAN 9: Şehir Merkezi Loft
-- =============================================
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = 'Şehir Merkezi Loft Daire' AND City = 'İstanbul' AND District = 'Beyoğlu')
BEGIN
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
    
    SET @NewAdId = SCOPE_IDENTITY();
    
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES 
        (@NewAdId, 'https://images.unsplash.com/photo-1600566753190-17f0baa2a6c3?w=800', 'Loft açık plan', 1, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?w=800', 'Yüksek tavanlı salon', 0, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1600607687920-4e2a09cf159d?w=800', 'Modern mutfak', 0, GETDATE());
END
GO

-- =============================================
-- İLAN 10: Klasik Osmanlı Evi
-- =============================================
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = 'Restore Edilmiş Klasik Osmanlı Evi' AND City = 'Bursa' AND District = 'Osmangazi')
BEGIN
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
    
    SET @NewAdId = SCOPE_IDENTITY();
    
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES 
        (@NewAdId, 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800', 'Klasik Osmanlı evi dış görünüm', 1, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1600566753190-17f0baa2a6c3?w=800', 'Tarihi avlu', 0, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?w=800', 'Restore edilmiş iç mekan', 0, GETDATE());
END
GO

-- =============================================
-- İLAN 11: Modern 4+1 Daire
-- =============================================
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = 'Modern 4+1 Daire - Site İçinde' AND City = 'Ankara' AND District = 'Çankaya')
BEGIN
    INSERT INTO Ads (Title, Description, Price, City, District, Address, CategoryId, UserId, CreatedDate, IsActive, ViewCount)
    VALUES (
        'Modern 4+1 Daire - Site İçinde',
        'Yeni yapı, modern 4+1 daire. Site içinde havuz, spor salonu, güvenlik. 160 m², 8. kat, manzaralı. Premium malzemeler.',
        4200000.00,
        'Ankara',
        'Çankaya',
        'Kızılay Mahallesi Modern Sokak No:67',
        @KonutCategoryId,
        @Firma6UserId,
        DATEADD(day, -11, GETDATE()),
        1,
        198
    );
    
    SET @NewAdId = SCOPE_IDENTITY();
    
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES 
        (@NewAdId, 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=800', 'Modern daire salon', 1, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?w=800', 'Geniş mutfak', 0, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1631889993954-35bb69a4d4df?w=800', 'Master yatak odası', 0, GETDATE());
END
GO

-- =============================================
-- İLAN 12: Kırsal Çiftlik Evi
-- =============================================
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = 'Kırsal Çiftlik Evi - Doğa İçinde' AND City = 'İzmir')
BEGIN
    INSERT INTO Ads (Title, Description, Price, City, District, Address, CategoryId, UserId, CreatedDate, IsActive, ViewCount)
    VALUES (
        'Kırsal Çiftlik Evi - Doğa İçinde',
        'Doğa içinde çiftlik evi. Geniş arazi, ahır, depo. Organik tarım için ideal. 3+1, 200 m² kapalı, 5000 m² arazi.',
        2800000.00,
        'İzmir',
        'Bergama',
        'Kırsal Mahalle Çiftlik Sokak No:22',
        @KonutCategoryId,
        @Firma7UserId,
        DATEADD(day, -12, GETDATE()),
        1,
        145
    );
    
    SET @NewAdId = SCOPE_IDENTITY();
    
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES 
        (@NewAdId, 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800', 'Çiftlik evi dış görünüm', 1, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1600607687920-4e2a09cf159d?w=800', 'Geniş arazi', 0, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1600566753190-17f0baa2a6c3?w=800', 'Rustik iç mekan', 0, GETDATE());
END
GO

-- =============================================
-- İLAN 13: Duplex Daire
-- =============================================
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = 'Duplex Daire - İki Katlı' AND City = 'İstanbul' AND District = 'Ataşehir')
BEGIN
    INSERT INTO Ads (Title, Description, Price, City, District, Address, CategoryId, UserId, CreatedDate, IsActive, ViewCount)
    VALUES (
        'Duplex Daire - İki Katlı',
        'Lüks duplex daire, iki katlı. Geniş teras, jakuzi. 5+2, 280 m², en üst 2 kat. Şehir manzarası, premium konfor.',
        6800000.00,
        'İstanbul',
        'Ataşehir',
        'Ataşehir Mahallesi Duplex Sokak No:45',
        @KonutCategoryId,
        @Firma8UserId,
        DATEADD(day, -13, GETDATE()),
        1,
        267
    );
    
    SET @NewAdId = SCOPE_IDENTITY();
    
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES 
        (@NewAdId, 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=800', 'Duplex teras', 1, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1600607687644-c7171b42498b?w=800', 'Üst kat salon', 0, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1600566753190-17f0baa2a6c3?w=800', 'Alt kat yaşam alanı', 0, GETDATE());
END
GO

-- =============================================
-- İLAN 14: Yalı - Boğaz Manzaralı
-- =============================================
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = 'Yalı - Boğaz Manzaralı' AND City = 'İstanbul' AND District = 'Beşiktaş')
BEGIN
    INSERT INTO Ads (Title, Description, Price, City, District, Address, CategoryId, UserId, CreatedDate, IsActive, ViewCount)
    VALUES (
        'Yalı - Boğaz Manzaralı',
        'Boğaz manzaralı tarihi yalı. Restore edilmiş, lüks konfor. Özel iskele, bahçe. 8+4, 600 m², tarihi değer.',
        25000000.00,
        'İstanbul',
        'Beşiktaş',
        'Bebek Mahallesi Yalı Sokak No:1',
        @KonutCategoryId,
        @Firma9UserId,
        DATEADD(day, -14, GETDATE()),
        1,
        512
    );
    
    SET @NewAdId = SCOPE_IDENTITY();
    
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES 
        (@NewAdId, 'https://images.unsplash.com/photo-1613977257363-707ba9348227?w=800', 'Boğaz manzaralı yalı', 1, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=800', 'Özel iskele', 0, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1600607687644-c7171b42498b?w=800', 'Tarihi iç mekan', 0, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1600607687920-4e2a09cf159d?w=800', 'Bahçe ve manzara', 0, GETDATE());
END
GO

-- =============================================
-- İLAN 15: Minimalist Stüdyo
-- =============================================
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = 'Minimalist Stüdyo - Şehir Merkezi' AND City = 'Ankara' AND District = 'Çankaya')
BEGIN
    INSERT INTO Ads (Title, Description, Price, City, District, Address, CategoryId, UserId, CreatedDate, IsActive, ViewCount)
    VALUES (
        'Minimalist Stüdyo - Şehir Merkezi',
        'Şehir merkezinde minimalist stüdyo. Modern tasarım, ferah. Genç profesyoneller için. 40 m², 3. kat, manzaralı.',
        650000.00,
        'Ankara',
        'Çankaya',
        'Kızılay Mahallesi Stüdyo Sokak No:89',
        @KonutCategoryId,
        @Firma10UserId,
        DATEADD(day, -15, GETDATE()),
        1,
        123
    );
    
    SET @NewAdId = SCOPE_IDENTITY();
    
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES 
        (@NewAdId, 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=800', 'Minimalist stüdyo', 1, GETDATE()),
        (@NewAdId, 'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=800', 'Kompakt yaşam alanı', 0, GETDATE());
END
GO

PRINT '========================================';
PRINT 'TÜM KONUT İLANLARI BAŞARIYLA EKLENDİ!';
PRINT 'Toplam 15 adet çekici konut ilanı';
PRINT 'Her ilan için görsel fotoğraflar eklendi';
PRINT '========================================';
GO

-- Kontrol sorgusu
SELECT 
    COUNT(*) AS ToplamIlan,
    COUNT(DISTINCT a.AdId) AS IlanSayisi,
    COUNT(p.PhotoId) AS ToplamFotoğraf
FROM Ads a
LEFT JOIN Photos p ON a.AdId = p.AdId
WHERE a.CategoryId = (SELECT CategoryId FROM Categories WHERE Name = 'Konut')
AND a.IsActive = 1;
GO

