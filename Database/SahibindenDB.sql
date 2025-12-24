-- =============================================
-- TABLES
-- =============================================

-- Users Table
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Users]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Users] (
        [UserId] INT IDENTITY(1,1) PRIMARY KEY,
        [Username] NVARCHAR(100) NOT NULL UNIQUE,
        [Email] NVARCHAR(100) NOT NULL UNIQUE,
        [Password] NVARCHAR(255) NOT NULL,
        [Role] NVARCHAR(50) NOT NULL DEFAULT 'User', -- Admin, User, FirmaSahibi
        [FullName] NVARCHAR(100) NULL,
        [Phone] NVARCHAR(20) NULL,
        [CompanyName] NVARCHAR(200) NULL,
        [CreatedDate] DATETIME NOT NULL DEFAULT GETDATE(),
        [IsActive] BIT NOT NULL DEFAULT 1
    );
END
GO

-- Categories Table
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Categories]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Categories] (
        [CategoryId] INT IDENTITY(1,1) PRIMARY KEY,
        [Name] NVARCHAR(100) NOT NULL,
        [Description] NVARCHAR(500) NULL
    );
END
GO

-- Ads Table
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Ads]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Ads] (
        [AdId] INT IDENTITY(1,1) PRIMARY KEY,
        [Title] NVARCHAR(200) NOT NULL,
        [Description] NTEXT NOT NULL,
        [Price] DECIMAL(18,2) NOT NULL,
        [City] NVARCHAR(50) NOT NULL,
        [District] NVARCHAR(200) NULL,
        [Address] NVARCHAR(500) NULL,
        [CategoryId] INT NOT NULL,
        [UserId] INT NOT NULL,
        [CreatedDate] DATETIME NOT NULL DEFAULT GETDATE(),
        [UpdatedDate] DATETIME NULL,
        [IsActive] BIT NOT NULL DEFAULT 1,
        [ViewCount] INT NOT NULL DEFAULT 0,
        FOREIGN KEY ([CategoryId]) REFERENCES [Categories]([CategoryId]),
        FOREIGN KEY ([UserId]) REFERENCES [Users]([UserId])
    );
END
GO

-- =============================================
-- PERFORMANCE INDEXES (Yeni!)
-- =============================================
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name = 'IX_Ads_Price' AND object_id = OBJECT_ID('Ads'))
    CREATE INDEX IX_Ads_Price ON Ads(Price);

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name = 'IX_Ads_City' AND object_id = OBJECT_ID('Ads'))
    CREATE INDEX IX_Ads_City ON Ads(City);

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name = 'IX_Ads_CreatedDate' AND object_id = OBJECT_ID('Ads'))
    CREATE INDEX IX_Ads_CreatedDate ON Ads(CreatedDate DESC);

GO

-- Photos Table
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Photos]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Photos] (
        [PhotoId] INT IDENTITY(1,1) PRIMARY KEY,
        [AdId] INT NOT NULL,
        [PhotoPath] NVARCHAR(500) NOT NULL,
        [AltText] NVARCHAR(200) NULL,
        [IsPrimary] BIT NOT NULL DEFAULT 0,
        [UploadDate] DATETIME NOT NULL DEFAULT GETDATE(),
        FOREIGN KEY ([AdId]) REFERENCES [Ads]([AdId]) ON DELETE CASCADE
    );
END
GO

-- Messages Table
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Messages]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Messages] (
        [MessageId] INT IDENTITY(1,1) PRIMARY KEY,
        [SenderId] INT NOT NULL,
        [ReceiverId] INT NOT NULL,
        [AdId] INT NOT NULL,
        [Content] NTEXT NOT NULL,
        [SentDate] DATETIME NOT NULL DEFAULT GETDATE(),
        [IsRead] BIT NOT NULL DEFAULT 0,
        FOREIGN KEY ([SenderId]) REFERENCES [Users]([UserId]),
        FOREIGN KEY ([ReceiverId]) REFERENCES [Users]([UserId]),
        FOREIGN KEY ([AdId]) REFERENCES [Ads]([AdId])
    );
END
GO

-- MessageLogs Table
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[MessageLogs]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[MessageLogs] (
        [LogId] INT IDENTITY(1,1) PRIMARY KEY,
        [MessageId] INT NOT NULL,
        [Action] NVARCHAR(50) NOT NULL,
        [ActionDate] DATETIME NOT NULL DEFAULT GETDATE(),
        [UserId] INT NULL
    );
END
GO

-- Questions Table
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Questions]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Questions] (
        [QuestionId] INT IDENTITY(1,1) PRIMARY KEY,
        [AdId] INT NOT NULL,
        [UserId] INT NOT NULL,
        [QuestionText] NTEXT NOT NULL,
        [AnswerText] NTEXT NULL,
        [AskedDate] DATETIME NOT NULL DEFAULT GETDATE(),
        [AnsweredDate] DATETIME NULL,
        [IsAnswered] BIT NOT NULL DEFAULT 0,
        FOREIGN KEY ([AdId]) REFERENCES [Ads]([AdId]) ON DELETE CASCADE,
        FOREIGN KEY ([UserId]) REFERENCES [Users]([UserId])
    );
END
GO

-- =============================================
-- VIEWS
-- =============================================

-- View: vw_ActiveAdsWithDetails
IF EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[vw_ActiveAdsWithDetails]'))
    DROP VIEW [dbo].[vw_ActiveAdsWithDetails];
GO

CREATE VIEW [dbo].[vw_ActiveAdsWithDetails]
AS
SELECT 
    a.AdId,
    a.Title,
    a.Price,
    a.City,
    a.District,
    a.CreatedDate,
    a.ViewCount,
    c.Name AS CategoryName,
    u.Username AS SellerUsername,
    u.CompanyName AS SellerCompany,
    u.FullName AS SellerFullName,
    u.Phone AS SellerPhone,
    (SELECT COUNT(*) FROM Photos WHERE AdId = a.AdId) AS PhotoCount,
    (SELECT COUNT(*) FROM Questions WHERE AdId = a.AdId) AS QuestionCount,
    (SELECT TOP 1 PhotoPath FROM Photos WHERE AdId = a.AdId AND IsPrimary = 1) AS PrimaryPhotoPath
FROM Ads a
INNER JOIN Categories c ON a.CategoryId = c.CategoryId
INNER JOIN Users u ON a.UserId = u.UserId
WHERE a.IsActive = 1;
GO

-- View: vw_MarketStatistics (Yeni!)
IF EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[vw_MarketStatistics]'))
    DROP VIEW [dbo].[vw_MarketStatistics];
GO

CREATE VIEW [dbo].[vw_MarketStatistics]
AS
SELECT 
    c.Name as CategoryName,
    COUNT(a.AdId) as AdCount,
    AVG(a.Price) as AveragePrice,
    SUM(a.ViewCount) as TotalViews
FROM Categories c
LEFT JOIN Ads a ON c.CategoryId = a.CategoryId AND a.IsActive = 1
GROUP BY c.Name;
GO

-- =============================================
-- STORED PROCEDURES
-- =============================================

-- SP1: GetAdsBySearch
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_GetAdsBySearch]') AND type in (N'P'))
    DROP PROCEDURE [dbo].[sp_GetAdsBySearch];
GO

CREATE PROCEDURE [dbo].[sp_GetAdsBySearch]
    @MinPrice DECIMAL(18,2) = NULL,
    @MaxPrice DECIMAL(18,2) = NULL,
    @City NVARCHAR(50) = NULL,
    @CategoryId INT = NULL,
    @StartDate DATETIME = NULL,
    @EndDate DATETIME = NULL
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        a.AdId, a.Title, a.Description, a.Price, a.City, a.District, a.Address, a.CreatedDate, a.ViewCount,
        c.Name AS CategoryName, u.Username AS SellerUsername, u.CompanyName,
        (SELECT TOP 1 PhotoPath FROM Photos WHERE AdId = a.AdId AND IsPrimary = 1) AS PrimaryPhoto
    FROM Ads a
    INNER JOIN Categories c ON a.CategoryId = c.CategoryId
    INNER JOIN Users u ON a.UserId = u.UserId
    WHERE a.IsActive = 1
        AND (@MinPrice IS NULL OR a.Price >= @MinPrice)
        AND (@MaxPrice IS NULL OR a.Price <= @MaxPrice)
        AND (@City IS NULL OR a.City = @City)
        AND (@CategoryId IS NULL OR a.CategoryId = @CategoryId)
        AND (@StartDate IS NULL OR a.CreatedDate >= @StartDate)
        AND (@EndDate IS NULL OR a.CreatedDate <= @EndDate)
    ORDER BY a.CreatedDate DESC;
END
GO

-- SP: Get User Ads
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_GetUserAds]') AND type in (N'P'))
    DROP PROCEDURE [dbo].[sp_GetUserAds];
GO

CREATE PROCEDURE [dbo].[sp_GetUserAds]
    @UserId INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT 
        a.AdId, a.Title, a.Price, a.City, a.CreatedDate, a.ViewCount, a.IsActive,
        c.Name AS CategoryName,
        (SELECT TOP 1 PhotoPath FROM Photos WHERE AdId = a.AdId AND IsPrimary = 1) AS PrimaryPhoto
    FROM Ads a
    INNER JOIN Categories c ON a.CategoryId = c.CategoryId
    WHERE a.UserId = @UserId
    ORDER BY a.CreatedDate DESC;
END
GO

-- SP: Get Ad Details (3 Result Sets)
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_GetAdDetails]') AND type in (N'P'))
    DROP PROCEDURE [dbo].[sp_GetAdDetails];
GO

CREATE PROCEDURE [dbo].[sp_GetAdDetails]
    @AdId INT
AS
BEGIN
    SET NOCOUNT ON;

    -- Update View Count
    UPDATE Ads SET ViewCount = ViewCount + 1 WHERE AdId = @AdId;

    -- 1. Result Set: Ad Details
    SELECT 
        a.AdId, a.Title, a.Description, a.Price, a.City, a.District, a.Address, a.CreatedDate, a.UpdatedDate, a.ViewCount,
        c.Name AS CategoryName,
        u.UserId, u.Username, u.FullName, u.Phone, u.CompanyName, u.Email
    FROM Ads a
    INNER JOIN Categories c ON a.CategoryId = c.CategoryId
    INNER JOIN Users u ON a.UserId = u.UserId
    WHERE a.AdId = @AdId;

    -- 2. Result Set: Photos
    SELECT PhotoId, PhotoPath, AltText, IsPrimary
    FROM Photos
    WHERE AdId = @AdId
    ORDER BY IsPrimary DESC, UploadDate ASC;

    -- 3. Result Set: Questions
    SELECT 
        q.QuestionId, q.QuestionText, q.AnswerText, q.AskedDate, q.AnsweredDate, q.IsAnswered,
        u.Username AS QuestionerUsername
    FROM Questions q
    INNER JOIN Users u ON q.UserId = u.UserId
    WHERE q.AdId = @AdId
    ORDER BY q.AskedDate DESC;
END
GO

-- SP: GetGlobalStats (Basitleştirilmiş)
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_GetStatistics]') AND type in (N'P'))
    DROP PROCEDURE [dbo].[sp_GetStatistics];
GO

CREATE PROCEDURE [dbo].[sp_GetStatistics]
AS
BEGIN
    SET NOCOUNT ON;
    SELECT 
        (SELECT COUNT(*) FROM Users) AS TotalUsers,
        (SELECT COUNT(*) FROM Ads WHERE IsActive = 1) AS ActiveAds,
        (SELECT COUNT(*) FROM Messages) AS TotalMessages,
        (SELECT COUNT(*) FROM Questions) AS TotalQuestions,
        (SELECT SUM(ViewCount) FROM Ads) AS TotalViews;
END
GO

-- =============================================
-- TRIGGERS
-- =============================================

-- TRG: Auto Set Primary Photo
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[trg_SetPrimaryPhoto]') AND type in (N'TR'))
    DROP TRIGGER [dbo].[trg_SetPrimaryPhoto];
GO

CREATE TRIGGER [dbo].[trg_SetPrimaryPhoto]
ON [dbo].[Photos]
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
    -- Eğer bu ilan için hiç primary fotoğraf yoksa, ilk eklenen fotoğrafı primary yap
    UPDATE Photos
    SET IsPrimary = 1
    FROM Photos p
    INNER JOIN inserted i ON p.PhotoId = i.PhotoId
    WHERE NOT EXISTS (SELECT 1 FROM Photos WHERE AdId = i.AdId AND IsPrimary = 1 AND PhotoId != i.PhotoId);
END
GO

-- TRG: Log Message Activity
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[trg_LogMessageActivity]') AND type in (N'TR'))
    DROP TRIGGER [dbo].[trg_LogMessageActivity];
GO

CREATE TRIGGER [dbo].[trg_LogMessageActivity]
ON [dbo].[Messages]
AFTER INSERT, DELETE
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT * FROM inserted)
        INSERT INTO MessageLogs (MessageId, Action, UserId)
        SELECT MessageId, 'Sent', SenderId FROM inserted;
    
    IF EXISTS (SELECT * FROM deleted)
        INSERT INTO MessageLogs (MessageId, Action, UserId)
        SELECT MessageId, 'Deleted', SenderId FROM deleted;
END
GO

PRINT 'Professional Database Layer Applied Successfully!';

