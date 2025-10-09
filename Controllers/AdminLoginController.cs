using Microsoft.AspNetCore.Mvc;

public class AdminLoginController : Controller
{
    // GET: /AdminLogin
    public IActionResult Index() => View();

    [HttpPost]
    public IActionResult Index(string username, string password)
    {
        // Login fixo
        if (username == "admin" && password == "123456")
        {
            // Marca sessão do admin
            HttpContext.Session.SetString("IsAdmin", "true");
            return RedirectToAction("Index", "Admin");
        }

        ViewBag.Error = "Usuário ou senha inválidos!";
        return View();
    }

    public IActionResult Logout()
    {
        HttpContext.Session.Remove("IsAdmin");
        return RedirectToAction("Index");
    }
}
