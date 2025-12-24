/*
 * ApplicationDbContext.cs
 * Entity Framework Core DbContext sınıfı
 * Veritabanı tabloları ile C# modelleri arasındaki köprü
 */

using Microsoft.EntityFrameworkCore;
using SahibindenProject.Models;

namespace SahibindenProject.Data
{
    /// <summary>
    /// Entity Framework Core DbContext
    /// Veritabanı işlemleri için kullanılır
    /// </summary>
    public class ApplicationDbContext : DbContext
    {
        // Constructor - Dependency Injection ile options alınır
        public ApplicationDbContext(DbContextOptions<ApplicationDbContext> options)
            : base(options)
        {
        }

        // Veritabanı tablolarını temsil eden DbSet'ler
        // Her DbSet bir tabloya karşılık gelir
        public DbSet<User> Users { get; set; }              // Kullanıcılar tablosu
        public DbSet<Category> Categories { get; set; }      // Kategoriler tablosu
        public DbSet<Ad> Ads { get; set; }                  // İlanlar tablosu
        public DbSet<Photo> Photos { get; set; }            // Fotoğraflar tablosu
        public DbSet<Message> Messages { get; set; }        // Mesajlar tablosu
        public DbSet<Question> Questions { get; set; }      // Sorular tablosu

        /// <summary>
        /// Model yapılandırması - Tablolar arası ilişkiler tanımlanır
        /// </summary>
        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            base.OnModelCreating(modelBuilder);

            // Tablolar arası ilişkileri yapılandır
            
            // Ads (İlanlar) - Categories (Kategoriler) ilişkisi: 1-N
            // Bir ilan bir kategoriye aittir, bir kategoride birden fazla ilan olabilir
            // RESTRICT: Kategori silinmeye çalışılırsa ve ilanlar varsa hata verir
            modelBuilder.Entity<Ad>()
                .HasOne(a => a.Category)          // Bir ilanın bir kategorisi var
                .WithMany(c => c.Ads)            // Bir kategorinin birden fazla ilanı var
                .HasForeignKey(a => a.CategoryId) // Foreign key: CategoryId
                .OnDelete(DeleteBehavior.Restrict); // Silme davranışı: Kısıtla

            // Ads (İlanlar) - Users (Kullanıcılar) ilişkisi: 1-N
            // Bir ilan bir kullanıcıya aittir, bir kullanıcının birden fazla ilanı olabilir
            modelBuilder.Entity<Ad>()
                .HasOne(a => a.User)              // Bir ilanın bir sahibi var
                .WithMany(u => u.Ads)             // Bir kullanıcının birden fazla ilanı var
                .HasForeignKey(a => a.UserId)     // Foreign key: UserId
                .OnDelete(DeleteBehavior.Restrict); // RESTRICT: Kullanıcı silinemez

            // Photos (Fotoğraflar) - Ads (İlanlar) ilişkisi: 1-N
            // Bir fotoğraf bir ilana aittir, bir ilanın birden fazla fotoğrafı olabilir
            // CASCADE: İlan silinirse fotoğraflar da silinir
            modelBuilder.Entity<Photo>()
                .HasOne(p => p.Ad)                // Bir fotoğrafın bir ilanı var
                .WithMany(a => a.Photos)          // Bir ilanın birden fazla fotoğrafı var
                .HasForeignKey(p => p.AdId)      // Foreign key: AdId
                .OnDelete(DeleteBehavior.Cascade); // CASCADE: İlan silinirse fotoğraflar da silinir

            // Messages (Mesajlar) - Users (Kullanıcılar) - Sender ilişkisi: 1-N
            // Bir mesaj bir gönderene aittir, bir kullanıcı birden fazla mesaj gönderebilir
            modelBuilder.Entity<Message>()
                .HasOne(m => m.Sender)            // Bir mesajın bir göndereni var
                .WithMany(u => u.SentMessages)    // Bir kullanıcının birden fazla gönderdiği mesaj var
                .HasForeignKey(m => m.SenderId)   // Foreign key: SenderId
                .OnDelete(DeleteBehavior.Restrict);

            // Messages (Mesajlar) - Users (Kullanıcılar) - Receiver ilişkisi: 1-N
            // Bir mesaj bir alıcıya aittir, bir kullanıcı birden fazla mesaj alabilir
            modelBuilder.Entity<Message>()
                .HasOne(m => m.Receiver)          // Bir mesajın bir alıcısı var
                .WithMany(u => u.ReceivedMessages) // Bir kullanıcının birden fazla aldığı mesaj var
                .HasForeignKey(m => m.ReceiverId) // Foreign key: ReceiverId
                .OnDelete(DeleteBehavior.Restrict);

            // Messages (Mesajlar) - Ads (İlanlar) ilişkisi: 1-N
            // Bir mesaj bir ilanla ilgilidir
            modelBuilder.Entity<Message>()
                .HasOne(m => m.Ad)                // Bir mesajın bir ilanı var
                .WithMany()                       // Bir ilanın birden fazla mesajı olabilir
                .HasForeignKey(m => m.AdId)      // Foreign key: AdId
                .OnDelete(DeleteBehavior.Restrict);

            // Questions (Sorular) - Ads (İlanlar) ilişkisi: 1-N
            // Bir soru bir ilana aittir, bir ilana birden fazla soru sorulabilir
            // CASCADE: İlan silinirse sorular da silinir
            modelBuilder.Entity<Question>()
                .HasOne(q => q.Ad)                // Bir sorunun bir ilanı var
                .WithMany(a => a.Questions)      // Bir ilanın birden fazla sorusu var
                .HasForeignKey(q => q.AdId)     // Foreign key: AdId
                .OnDelete(DeleteBehavior.Cascade); // CASCADE: İlan silinirse sorular da silinir

            // Questions (Sorular) - Users (Kullanıcılar) ilişkisi: 1-N
            // Bir soru bir kullanıcı tarafından sorulmuştur
            modelBuilder.Entity<Question>()
                .HasOne(q => q.User)              // Bir sorunun bir soranı var
                .WithMany(u => u.Questions)       // Bir kullanıcının birden fazla sorusu var
                .HasForeignKey(q => q.UserId)    // Foreign key: UserId
                .OnDelete(DeleteBehavior.Restrict);

            // Configure Triggers to avoid EF Core compatibility issues
            // EF Core uses OUTPUT clause for inserts which conflicts with tables having triggers
            // unless configured with HasTrigger
            modelBuilder.Entity<Ad>().ToTable(tb => tb.HasTrigger("trg_UpdateAdDate"));
            modelBuilder.Entity<Photo>().ToTable(tb => tb.HasTrigger("trg_SetPrimaryPhoto"));
            modelBuilder.Entity<Message>().ToTable(tb => tb.HasTrigger("trg_LogMessageActivity"));
            modelBuilder.Entity<User>().ToTable(tb => tb.HasTrigger("trg_PreventDeleteUserWithAds"));
        }
    }
}

