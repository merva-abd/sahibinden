-- =============================================
-- Sample Data for Testing
-- =============================================

USE SahibindenDB;
GO

-- Sample Ads (İlanlar)
-- Önce kategorileri kontrol et
DECLARE @KonutCategoryId INT;
DECLARE @BinaCategoryId INT;
DECLARE @Firma1UserId INT;
DECLARE @Firma2UserId INT;

SELECT @KonutCategoryId = CategoryId FROM Categories WHERE Name = 'Konut';
SELECT @BinaCategoryId = CategoryId FROM Categories WHERE Name = 'Bina';
SELECT @Firma1UserId = UserId FROM Users WHERE Username = 'firma1';
SELECT @Firma2UserId = UserId FROM Users WHERE Username = 'firma2';

-- Örnek İlan 1
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = 'Merkezde 3+1 Satılık Daire')
BEGIN
    INSERT INTO Ads (Title, Description, Price, City, District, Address, CategoryId, UserId, CreatedDate, IsActive, ViewCount)
    VALUES (
        'Merkezde 3+1 Satılık Daire',
        'Merkezi konumda, ferah ve aydınlık 3+1 daire. Balkonlu, asansörlü, güvenlikli site içinde. Ulaşım imkanları çok yakın.',
        2500000.00,
        'İstanbul',
        'Kadıköy',
        'Bağdat Caddesi No:123',
        @KonutCategoryId,
        @Firma1UserId,
        DATEADD(day, -5, GETDATE()),
        1,
        45
    );
END
GO

-- Örnek İlan 2
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = 'Lüks Villa - Deniz Manzaralı')
BEGIN
    INSERT INTO Ads (Title, Description, Price, City, District, Address, CategoryId, UserId, CreatedDate, IsActive, ViewCount)
    VALUES (
        'Lüks Villa - Deniz Manzaralı',
        'Muhteşem deniz manzaralı, 5+2 villa. Geniş bahçe, havuz, jakuzi. Özel plaj erişimi.',
        8500000.00,
        'Antalya',
        'Kemer',
        'Çamlıbel Mahallesi Villa Sokak No:45',
        @KonutCategoryId,
        @Firma2UserId,
        DATEADD(day, -3, GETDATE()),
        1,
        128
    );
END
GO

-- Örnek İlan 3
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = 'Ticari Bina - İş Merkezi')
BEGIN
    INSERT INTO Ads (Title, Description, Price, City, District, Address, CategoryId, UserId, CreatedDate, IsActive, ViewCount)
    VALUES (
        'Ticari Bina - İş Merkezi',
        'Şehir merkezinde 5 katlı ticari bina. Zemin kat mağaza, üst katlar ofis. Yüksek kira geliri potansiyeli.',
        15000000.00,
        'Ankara',
        'Çankaya',
        'Kızılay Mahallesi İş Merkezi Caddesi No:78',
        @BinaCategoryId,
        @Firma1UserId,
        DATEADD(day, -7, GETDATE()),
        1,
        89
    );
END
GO

-- Örnek İlan 4
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = '2+1 Bahçeli Müstakil Ev')
BEGIN
    INSERT INTO Ads (Title, Description, Price, City, District, Address, CategoryId, UserId, CreatedDate, IsActive, ViewCount)
    VALUES (
        '2+1 Bahçeli Müstakil Ev',
        'Şehir dışında, sakin bir bölgede bahçeli müstakil ev. Geniş bahçe, garaj, depo.',
        1200000.00,
        'Bursa',
        'Nilüfer',
        'Görükle Mahallesi Ev Sokak No:12',
        @KonutCategoryId,
        @Firma2UserId,
        DATEADD(day, -2, GETDATE()),
        1,
        67
    );
END
GO

-- Örnek İlan 5
IF NOT EXISTS (SELECT * FROM Ads WHERE Title = 'Apartman Dairesi - Yeni Yapı')
BEGIN
    INSERT INTO Ads (Title, Description, Price, City, District, Address, CategoryId, UserId, CreatedDate, IsActive, ViewCount)
    VALUES (
        'Apartman Dairesi - Yeni Yapı',
        'Yeni yapılmış, 2+1 daire. Modern tasarım, kaliteli malzemeler. Site içinde çocuk oyun alanı, otopark.',
        1800000.00,
        'İzmir',
        'Bornova',
        'Erzene Mahallesi Yeni Sokak No:34',
        @KonutCategoryId,
        @Firma1UserId,
        DATEADD(day, -1, GETDATE()),
        1,
        23
    );
END
GO

-- Örnek Fotoğraflar
DECLARE @Ad1Id INT, @Ad2Id INT, @Ad3Id INT, @Ad4Id INT, @Ad5Id INT;
SELECT @Ad1Id = AdId FROM Ads WHERE Title = 'Merkezde 3+1 Satılık Daire';
SELECT @Ad2Id = AdId FROM Ads WHERE Title = 'Lüks Villa - Deniz Manzaralı';
SELECT @Ad3Id = AdId FROM Ads WHERE Title = 'Ticari Bina - İş Merkezi';
SELECT @Ad4Id = AdId FROM Ads WHERE Title = '2+1 Bahçeli Müstakil Ev';
SELECT @Ad5Id = AdId FROM Ads WHERE Title = 'Apartman Dairesi - Yeni Yapı';

-- İlan 1 (Kadıköy) Fotoğrafları - Yeni fotoğrafı ekle
IF @Ad1Id IS NOT NULL AND NOT EXISTS (SELECT * FROM Photos WHERE AdId = @Ad1Id AND PhotoPath = '/images/ads/kadikoy_deniz_manzarali_3plus1.png')
BEGIN
    UPDATE Photos SET IsPrimary = 0 WHERE AdId = @Ad1Id;
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES (@Ad1Id, '/images/ads/kadikoy_deniz_manzarali_3plus1.png', 'Deniz Manzaralı Daire', 1, GETDATE());
END

-- İlan 2 Fotoğrafları
IF @Ad2Id IS NOT NULL AND NOT EXISTS (SELECT * FROM Photos WHERE AdId = @Ad2Id)
BEGIN
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES (@Ad2Id, 'https://images.unsplash.com/photo-1613977257363-707ba9348227?w=800', 'Lüks Villa', 1, GETDATE());
END

-- İlan 3 Fotoğrafları (Bina)
IF @Ad3Id IS NOT NULL AND NOT EXISTS (SELECT * FROM Photos WHERE AdId = @Ad3Id)
BEGIN
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES (@Ad3Id, 'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?w=800', 'Ticari İş Merkezi', 1, GETDATE());
END

-- İlan 4 Fotoğrafları
IF @Ad4Id IS NOT NULL AND NOT EXISTS (SELECT * FROM Photos WHERE AdId = @Ad4Id)
BEGIN
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES (@Ad4Id, 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800', 'Müstakil Ev', 1, GETDATE());
END

-- İlan 5 Fotoğrafları
IF @Ad5Id IS NOT NULL AND NOT EXISTS (SELECT * FROM Photos WHERE AdId = @Ad5Id)
BEGIN
    INSERT INTO Photos (AdId, PhotoPath, AltText, IsPrimary, UploadDate)
    VALUES (@Ad5Id, 'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=800', 'Modern Daire', 1, GETDATE());
END
GO

-- Örnek Sorular
DECLARE @TestUserId INT;
SELECT @TestUserId = UserId FROM Users WHERE Username = 'admin';

IF @TestUserId IS NOT NULL
BEGIN
    -- İlan 1 için soru
    IF NOT EXISTS (SELECT * FROM Questions WHERE AdId = (SELECT AdId FROM Ads WHERE Title = 'Merkezde 3+1 Satılık Daire') AND UserId = @TestUserId)
    BEGIN
        INSERT INTO Questions (AdId, UserId, QuestionText, AskedDate, IsAnswered)
        VALUES (
            (SELECT AdId FROM Ads WHERE Title = 'Merkezde 3+1 Satılık Daire'),
            @TestUserId,
            'Daire kaçıncı katta? Asansör var mı?',
            DATEADD(day, -4, GETDATE()),
            0
        );
    END

    -- İlan 2 için soru ve cevap
    IF NOT EXISTS (SELECT * FROM Questions WHERE AdId = (SELECT AdId FROM Ads WHERE Title = 'Lüks Villa - Deniz Manzaralı') AND UserId = @TestUserId)
    BEGIN
        INSERT INTO Questions (AdId, UserId, QuestionText, AnswerText, AskedDate, AnsweredDate, IsAnswered)
        VALUES (
            (SELECT AdId FROM Ads WHERE Title = 'Lüks Villa - Deniz Manzaralı'),
            @TestUserId,
            'Villa kaç metrekare? Bahçe büyüklüğü nedir?',
            'Villa 350 m² kapalı alan, bahçe 800 m². Havuz ve jakuzi mevcut.',
            DATEADD(day, -2, GETDATE()),
            DATEADD(day, -1, GETDATE()),
            1
        );
    END
END
GO

PRINT 'Sample data inserted successfully!';
GO





