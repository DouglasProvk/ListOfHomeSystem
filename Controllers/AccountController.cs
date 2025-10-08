using Microsoft.AspNetCore.Mvc;
using ListOfHomeSystem.Data;
using ListOfHomeSystem.Models;
using Microsoft.Data.SqlClient;

namespace ListOfHomeSystem.Controllers
{
    public class AccountController : Controller
    {
        private readonly DbHelper _db;

        public AccountController(DbHelper db)
        {
            _db = db;
        }

        public IActionResult Register() => View();

        [HttpPost]
        public IActionResult Register(User user)
        {
            if (!ModelState.IsValid) return View(user);

            using var conn = _db.GetConnection();
            var cmd = new SqlCommand("INSERT INTO Users (Username, Password) VALUES (@u,@p)", conn);
            cmd.Parameters.AddWithValue("@u", user.Username);
            cmd.Parameters.AddWithValue("@p", user.Password);
            cmd.ExecuteNonQuery();

            TempData["Message"] = "Usuário registrado com sucesso!";
            return RedirectToAction("Login");
        }

        public IActionResult Login() => View();

        [HttpPost]
        public IActionResult Login(User login)
        {
            using var conn = _db.GetConnection();
            var cmd = new SqlCommand("SELECT Id, Username FROM Users WHERE Username=@u AND Password=@p", conn);
            cmd.Parameters.AddWithValue("@u", login.Username);
            cmd.Parameters.AddWithValue("@p", login.Password);

            var reader = cmd.ExecuteReader();
            if (reader.Read())
            {
                HttpContext.Session.SetInt32("UserId", reader.GetInt32(0));
                HttpContext.Session.SetString("Username", reader.GetString(1));
                return RedirectToAction("Index", "Present");
            }

            ModelState.AddModelError("", "Usuário ou senha inválidos");
            return View(login);
        }

        public IActionResult Logout()
        {
            HttpContext.Session.Clear();
            return RedirectToAction("Login");
        }
    }
}
