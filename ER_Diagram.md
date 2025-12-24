# ER Diyagramı - Sahibinden Project

## Tablolar ve İlişkiler

### 1. Users (Kullanıcılar)
- **UserId** (PK, Identity)
- Username (Unique)
- Email (Unique)
- Password
- Role (Admin, User, FirmaSahibi)
- FullName
- Phone
- CompanyName (FirmaSahibi için)
- CreatedDate
- IsActive

**İlişkiler:**
- 1:N → Ads (Bir kullanıcının birden fazla ilanı olabilir)
- 1:N → Messages (Gönderilen mesajlar - SenderId)
- 1:N → Messages (Alınan mesajlar - ReceiverId)
- 1:N → Questions (Bir kullanıcının birden fazla sorusu olabilir)

### 2. Categories (Kategoriler)
- **CategoryId** (PK, Identity)
- Name
- Description

**İlişkiler:**
- 1:N → Ads (Bir kategoride birden fazla ilan olabilir)

### 3. Ads (İlanlar)
- **AdId** (PK, Identity)
- Title
- Description
- Price
- City
- District
- Address
- **CategoryId** (FK → Categories)
- **UserId** (FK → Users)
- CreatedDate
- UpdatedDate
- IsActive
- ViewCount

**İlişkiler:**
- N:1 → Categories (Her ilan bir kategoriye aittir)
- N:1 → Users (Her ilan bir kullanıcıya aittir)
- 1:N → Photos (Bir ilanın birden fazla fotoğrafı olabilir)
- 1:N → Questions (Bir ilana birden fazla soru sorulabilir)
- 1:N → Messages (Bir ilan hakkında birden fazla mesaj gönderilebilir)

### 4. Photos (Fotoğraflar)
- **PhotoId** (PK, Identity)
- **AdId** (FK → Ads, CASCADE DELETE)
- PhotoPath
- AltText
- IsPrimary
- UploadDate

**İlişkiler:**
- N:1 → Ads (Her fotoğraf bir ilana aittir, ilan silinirse fotoğraflar da silinir)

### 5. Messages (Mesajlar)
- **MessageId** (PK, Identity)
- **SenderId** (FK → Users)
- **ReceiverId** (FK → Users)
- **AdId** (FK → Ads)
- Content
- SentDate
- IsRead

**İlişkiler:**
- N:1 → Users (Gönderen - SenderId)
- N:1 → Users (Alıcı - ReceiverId)
- N:1 → Ads (Her mesaj bir ilanla ilgilidir)

### 6. Questions (Sorular)
- **QuestionId** (PK, Identity)
- **AdId** (FK → Ads, CASCADE DELETE)
- **UserId** (FK → Users)
- QuestionText
- AnswerText
- AskedDate
- AnsweredDate
- IsAnswered

**İlişkiler:**
- N:1 → Ads (Her soru bir ilana aittir, ilan silinirse sorular da silinir)
- N:1 → Users (Her soru bir kullanıcı tarafından sorulmuştur)

## İlişki Tipleri

1. **Users ↔ Ads**: 1:N (Bir kullanıcı birden fazla ilan verebilir)
2. **Categories ↔ Ads**: 1:N (Bir kategoride birden fazla ilan olabilir)
3. **Ads ↔ Photos**: 1:N (Bir ilanın birden fazla fotoğrafı olabilir, CASCADE DELETE)
4. **Ads ↔ Questions**: 1:N (Bir ilana birden fazla soru sorulabilir, CASCADE DELETE)
5. **Users ↔ Messages (Sender)**: 1:N (Bir kullanıcı birden fazla mesaj gönderebilir)
6. **Users ↔ Messages (Receiver)**: 1:N (Bir kullanıcı birden fazla mesaj alabilir)
7. **Ads ↔ Messages**: 1:N (Bir ilan hakkında birden fazla mesaj gönderilebilir)
8. **Users ↔ Questions**: 1:N (Bir kullanıcı birden fazla soru sorabilir)

## Önemli Notlar

- **CASCADE DELETE**: Photos ve Questions tablolarında AdId için CASCADE DELETE kullanılmıştır. Bir ilan silindiğinde, o ilana ait fotoğraflar ve sorular da otomatik olarak silinir.
- **RESTRICT DELETE**: Diğer tüm foreign key ilişkilerinde RESTRICT kullanılmıştır. Bu sayede ilişkili kayıtlar varken ana kayıt silinemez.
- **Unique Constraints**: Users tablosunda Username ve Email alanları unique'dir.

## Veritabanı Nesneleri

### Stored Procedures (5 adet)
1. **sp_GetAdsBySearch**: İlan arama (fiyat, şehir, kategori, tarih filtreleri)
2. **sp_GetUserAds**: Kullanıcının ilanlarını getirir
3. **sp_GetAdDetails**: İlan detaylarını getirir ve view count'u artırır
4. **sp_GetUserMessages**: Kullanıcının mesajlarını getirir (Gönderilen/Gelen/Tümü)
5. **sp_GetStatistics**: Admin paneli için istatistikleri getirir

### Triggers (4 adet)
1. **trg_UpdateAdDate**: İlan güncellendiğinde UpdatedDate'i otomatik günceller
2. **trg_SetPrimaryPhoto**: İlk eklenen fotoğrafı otomatik primary yapar
3. **trg_LogMessageActivity**: Mesaj işlemlerini loglar
4. **trg_PreventDeleteUserWithAds**: Aktif ilanı olan kullanıcının silinmesini engeller

### Views (1 adet)
1. **vw_ActiveAdsWithDetails**: Aktif ilanların detaylı bilgilerini gösterir (kategori, satıcı, fotoğraf sayısı, soru sayısı vb.)

### Functions (3 adet)
1. **fn_GetUserTotalAdValue**: Kullanıcının aktif ilanlarının toplam değerini hesaplar
2. **fn_GetAdCountByCity**: Belirli bir şehirdeki aktif ilan sayısını döner
3. **fn_GetAverageQuestionResponseTime**: Sorulara verilen ortalama cevap süresini saat cinsinden hesaplar





