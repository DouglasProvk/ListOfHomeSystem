using Microsoft.AspNetCore.Mvc;
using ListOfHomeSystem.Data;
using ListOfHomeSystem.Models;
using Microsoft.Data.SqlClient;
using System.Text.Json;
using System.Data;

namespace ListOfHomeSystem.Controllers
{
    public class PresentController : Controller
    {
        private readonly DbHelper _db;
        public PresentController(DbHelper db) => _db = db;

        private int? CurrentUserId => HttpContext.Session.GetInt32("UserId"); // pega o id do usuário logado na sessão

        //private string CurrentUsername => HttpContext.Session.GetString("Username"); // essa merda bugava tudooo!!


        public IActionResult Index() // Listagem de presentes
        {
            var list = new List<Present>();
            using var conn = _db.GetConnection(); // abre a conexão com o banco
            var cmd = new SqlCommand(
                @"SELECT p.Id,p.Name,p.Description,p.IsReserved,p.ReservedByUserId,u.Username
                  FROM Presents p
                  LEFT JOIN Users u ON p.ReservedByUserId=u.Id ORDER BY p.IsReserved ASC, p.Name ASC", conn);

            var reader = cmd.ExecuteReader();
            while (reader.Read())
            {
                list.Add(new Present // adiciona cada presente na lista
                {
                    Id = reader.GetInt32(0),
                    Name = reader.GetString(1),
                    Description = reader.GetString(2),
                    IsReserved = reader.GetBoolean(3),
                    ReservedByUserId = reader.IsDBNull(4) ? null : reader.GetInt32(4),
                    ReservedByUsername = reader.IsDBNull(5) ? null : reader.GetString(5)
                });
            }
            return View(list);
        }

        [HttpPost]
        public async Task<IActionResult> Reserve()
        {
            // 1) obter dados (JSON ou form)
            int presentId = 0;
            string username = null;

            try
            {
                var contentType = Request.ContentType ?? "";

                if (contentType.IndexOf("application/json", StringComparison.OrdinalIgnoreCase) >= 0)
                {
                    using var sr = new StreamReader(Request.Body);
                    var body = await sr.ReadToEndAsync();
                    if (!string.IsNullOrWhiteSpace(body))
                    {
                        var dto = JsonSerializer.Deserialize<ReserveRequest>(body, new JsonSerializerOptions { PropertyNameCaseInsensitive = true });
                        if (dto != null)
                        {
                            presentId = dto.PresentId;
                            username = dto.Username;
                        }
                    }
                }
                else
                {
                    // form submit fallback
                    if (Request.HasFormContentType)
                    {
                        int.TryParse(Request.Form["PresentId"], out presentId);
                        username = Request.Form["Username"];
                    }
                }

                if (presentId <= 0 || string.IsNullOrWhiteSpace(username))
                    return BadRequest(new { message = "PresentId ou Username inválido." });

                // 2) persistência
                using var conn = _db.GetConnection();
                if (conn.State != ConnectionState.Open) conn.Open();

                int userId;
                using (var checkCmd = new SqlCommand("SELECT Id FROM Users WHERE Username = @u", conn))
                {
                    checkCmd.Parameters.AddWithValue("@u", username);
                    using var rdr = checkCmd.ExecuteReader();
                    if (rdr.Read())
                    {
                        userId = rdr.GetInt32(0);
                    }
                    else
                    {
                        rdr.Close();
                        using var insertCmd = new SqlCommand("INSERT INTO Users (Username) OUTPUT INSERTED.Id VALUES (@u)", conn);
                        insertCmd.Parameters.AddWithValue("@u", username);
                        userId = (int)insertCmd.ExecuteScalar();
                    }
                }

                using var reserveCmd = new SqlCommand(
                    "UPDATE Presents SET IsReserved = 1, ReservedByUserId = @uid WHERE Id = @pid AND IsReserved = 0", conn);
                reserveCmd.Parameters.AddWithValue("@uid", userId);
                reserveCmd.Parameters.AddWithValue("@pid", presentId);

                int affected = reserveCmd.ExecuteNonQuery();
                if (affected == 0)
                    return BadRequest(new { message = "O presente já foi reservado ou não existe." });

                // 3) responder — JSON para AJAX, ou redirect para form normal
                if (contentType.IndexOf("application/json", StringComparison.OrdinalIgnoreCase) >= 0)
                    return Json(new { success = true, username });
                else
                    return RedirectToAction("Index");
            }
            catch (Exception ex)
            {
                // Se tiver ILogger, logue aqui. Retornamos mensagem para facilitar debugging.
                return StatusCode(500, new { message = "Erro interno: " + ex.Message });
            }
        }

        public class ReserveRequest
        {
            public int PresentId { get; set; }
            public string Username { get; set; }
        }

        public IActionResult Create()
        {
            if (HttpContext.Session.GetString("IsAdmin") != "true")
                return RedirectToAction("Login", "Admin");

            return View();
        }


    }
}
