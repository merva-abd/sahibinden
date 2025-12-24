using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.SqlClient;
using SahibindenProject.Data;
using SahibindenProject.Models;

namespace SahibindenProject.Controllers
{
    public class MessageController : Controller
    {
        private readonly ApplicationDbContext _context;
        private readonly IConfiguration _configuration;

        public MessageController(ApplicationDbContext context, IConfiguration configuration)
        {
            _context = context;
            _configuration = configuration;
        }

        // GET: Message/Index
        public IActionResult Index(string? messageType)
        {
            var userId = HttpContext.Session.GetInt32("UserId");
            if (userId == null)
            {
                return RedirectToAction("Login", "Account");
            }

            var connectionString = _configuration.GetConnectionString("DefaultConnection")
                ?? "Server=localhost;Database=SahibindenDB;Trusted_Connection=True;TrustServerCertificate=True;";

            var messages = new List<object>();

            using (var connection = new SqlConnection(connectionString))
            {
                connection.Open();
                var command = new SqlCommand("sp_GetUserMessages", connection)
                {
                    CommandType = System.Data.CommandType.StoredProcedure
                };
                command.Parameters.AddWithValue("@UserId", userId.Value);
                command.Parameters.AddWithValue("@MessageType", messageType ?? "All");

                using (var reader = command.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        messages.Add(new
                        {
                            MessageId = reader.GetInt32(0),
                            Content = reader.GetString(1),
                            SentDate = reader.GetDateTime(2),
                            IsRead = reader.GetBoolean(3),
                            AdTitle = reader.GetString(4),
                            AdId = reader.GetInt32(5),
                            OtherUser = reader.GetString(6)
                        });
                    }
                }
            }

            ViewBag.MessageType = messageType ?? "All";
            return View(messages);
        }

        // POST: Message/Send
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Send(int adId, int receiverId, string content)
        {
            var senderId = HttpContext.Session.GetInt32("UserId");
            if (senderId == null)
            {
                return Json(new { success = false, message = "Giriş yapmanız gerekiyor." });
            }

            if (string.IsNullOrWhiteSpace(content))
            {
                return Json(new { success = false, message = "Mesaj içeriği boş olamaz." });
            }

            var message = new Message
            {
                SenderId = senderId.Value,
                ReceiverId = receiverId,
                AdId = adId,
                Content = content,
                SentDate = DateTime.Now,
                IsRead = false
            };

            _context.Messages.Add(message);
            await _context.SaveChangesAsync();

            return Json(new { success = true, message = "Mesaj başarıyla gönderildi." });
        }

        // POST: Message/MarkAsRead
        [HttpPost]
        public async Task<IActionResult> MarkAsRead(int messageId)
        {
            var message = await _context.Messages.FindAsync(messageId);
            if (message != null)
            {
                message.IsRead = true;
                _context.Update(message);
                await _context.SaveChangesAsync();
            }

            return Json(new { success = true });
        }

        // POST: Message/Edit
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Edit(int messageId, string content)
        {
            var userId = HttpContext.Session.GetInt32("UserId");
            if (userId == null) return Json(new { success = false, message = "Giriş yapmanız gerekiyor." });

            var message = await _context.Messages.FindAsync(messageId);
            if (message == null) return Json(new { success = false, message = "Mesaj bulunamadı." });

            if (message.SenderId != userId) return Json(new { success = false, message = "Sadece kendi mesajınızı düzenleyebilirsiniz." });

            message.Content = content;
            _context.Update(message);
            await _context.SaveChangesAsync();

            return Json(new { success = true });
        }

        // POST: Message/Delete
        [HttpPost]
        public async Task<IActionResult> Delete(int messageId)
        {
            var userId = HttpContext.Session.GetInt32("UserId");
            if (userId == null) return Json(new { success = false, message = "Giriş yapmanız gerekiyor." });

            var message = await _context.Messages.FindAsync(messageId);
            if (message == null) return Json(new { success = false, message = "Mesaj bulunamadı." });

            // Sadece gönderen silebilir (veya mantığa göre alıcı da silebilir, şimdilik gönderen)
            if (message.SenderId != userId) return Json(new { success = false, message = "Sadece kendi mesajınızı silebilirsiniz." });

            _context.Messages.Remove(message);
            await _context.SaveChangesAsync();

            return Json(new { success = true });
        }
    }
}





