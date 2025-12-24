using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using SahibindenProject.Data;
using SahibindenProject.Models;

namespace SahibindenProject.Controllers
{
    public class QuestionController : Controller
    {
        private readonly ApplicationDbContext _context;

        public QuestionController(ApplicationDbContext context)
        {
            _context = context;
        }

        // POST: Question/Ask
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Ask(int adId, string questionText)
        {
            var userId = HttpContext.Session.GetInt32("UserId");
            if (userId == null)
            {
                return Json(new { success = false, message = "Giriş yapmanız gerekiyor." });
            }

            if (string.IsNullOrWhiteSpace(questionText))
            {
                return Json(new { success = false, message = "Soru metni boş olamaz." });
            }

            var question = new Question
            {
                AdId = adId,
                UserId = userId.Value,
                QuestionText = questionText,
                AskedDate = DateTime.Now,
                IsAnswered = false
            };

            _context.Questions.Add(question);
            await _context.SaveChangesAsync();

            return Json(new { success = true, message = "Soru başarıyla gönderildi." });
        }

        // POST: Question/Answer
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Answer(int questionId, string answerText)
        {
            var userId = HttpContext.Session.GetInt32("UserId");
            if (userId == null)
            {
                return Json(new { success = false, message = "Giriş yapmanız gerekiyor." });
            }

            var question = await _context.Questions
                .Include(q => q.Ad)
                .FirstOrDefaultAsync(q => q.QuestionId == questionId);

            if (question == null)
            {
                return Json(new { success = false, message = "Soru bulunamadı." });
            }

            // Sadece ilan sahibi cevap verebilir
            if (question.Ad.UserId != userId.Value)
            {
                return Json(new { success = false, message = "Bu soruya sadece ilan sahibi cevap verebilir." });
            }

            question.AnswerText = answerText;
            question.IsAnswered = true;
            question.AnsweredDate = DateTime.Now;

            _context.Update(question);
            await _context.SaveChangesAsync();

            return Json(new { success = true, message = "Cevap başarıyla gönderildi." });
        }

        // POST: Question/Edit
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Edit(int questionId, string questionText)
        {
            var userId = HttpContext.Session.GetInt32("UserId");
            if (userId == null) return Json(new { success = false, message = "Giriş yapmanız gerekiyor." });

            var question = await _context.Questions.FindAsync(questionId);
            if (question == null) return Json(new { success = false, message = "Soru bulunamadı." });

            if (question.UserId != userId) return Json(new { success = false, message = "Sadece kendi sorunuzu düzenleyebilirsiniz." });

            // Cevaplanmış sorular düzenlenemez (opsiyonel kural)
            if (question.IsAnswered) return Json(new { success = false, message = "Cevaplanmış sorular düzenlenemez." });

            question.QuestionText = questionText;
            _context.Update(question);
            await _context.SaveChangesAsync();

            return Json(new { success = true });
        }

        // POST: Question/Delete
        [HttpPost]
        public async Task<IActionResult> Delete(int questionId)
        {
            var userId = HttpContext.Session.GetInt32("UserId");
            if (userId == null) return Json(new { success = false, message = "Giriş yapmanız gerekiyor." });

            var question = await _context.Questions.FindAsync(questionId);
            if (question == null) return Json(new { success = false, message = "Soru bulunamadı." });

            if (question.UserId != userId) return Json(new { success = false, message = "Sadece kendi sorunuzu silebilirsiniz." });

            _context.Questions.Remove(question);
            await _context.SaveChangesAsync();

            return Json(new { success = true });
        }
    }
}





