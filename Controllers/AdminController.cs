using Microsoft.AspNetCore.Mvc;

namespace ListOfHomeSystem.Controllers
{
    public class AdminController : Controller
    {
        private const string AdminUser = "admin";
        private const string AdminPassword = "1234";

        public IActionResult Login()
        {
            return View();
        }

        [HttpPost]
        public IActionResult Login(string username, string password)
        {
            if (username == AdminUser && password == AdminPassword)
            {
                HttpContext.Session.SetString("IsAdmin", "true");
                TempData["Message"] = "Login realizado com sucesso!";
                return RedirectToAction("Index", "Present");
            }

            ViewBag.Error = "Usuário ou senha inválidos!";
            return View();
        }

        public IActionResult Logout()
        {
            HttpContext.Session.Clear();
            TempData["Message"] = "Logout realizado.";
            return RedirectToAction("Index", "Present");
        }
    }
}
