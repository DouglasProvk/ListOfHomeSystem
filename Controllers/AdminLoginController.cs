using Microsoft.AspNetCore.Mvc;

namespace ListOfHomeSystem.Controllers
{
    public class AdminLoginController : Controller
    {
        private const string AdminUser = "admin";
        private const string AdminPass = "123";

        [HttpGet]
        public IActionResult Login()
        {
            return View();
        }

        [HttpPost]
        public IActionResult Login(string username, string password)
        {
            if (username == AdminUser && password == AdminPass)
            {
                HttpContext.Session.SetString("IsAdmin", "true");
                return RedirectToAction("Index", "Present");
            }

            ViewBag.Error = "Usuário ou senha inválidos!";
            return View();
        }

        public IActionResult Logout()
        {
            HttpContext.Session.Remove("IsAdmin");
            return RedirectToAction("Index", "Present");
        }
    }
}
