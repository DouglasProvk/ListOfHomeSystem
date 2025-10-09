using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.SqlClient;
using ListOfHomeSystem.Models;
using ListOfHomeSystem.Data;
using Microsoft.AspNetCore.Mvc.Filters;

public class AdminController : Controller
{
    private readonly DbHelper _db;
    public AdminController(DbHelper db) => _db = db;

    public override void OnActionExecuting(ActionExecutingContext context)
    {
        if (HttpContext.Session.GetString("IsAdmin") != "true")
        {
            context.Result = RedirectToAction("Index", "AdminLogin");
            return;
        }
        base.OnActionExecuting(context);
    }

    // Lista todos os presentes
    public IActionResult Index()
    {
        var list = new List<Present>();
        using var conn = _db.GetConnection();
        var cmd = new SqlCommand(
            "SELECT Id, Name, Description, IsReserved, ReservedByUserId FROM Presents ORDER BY Id", conn);
        var reader = cmd.ExecuteReader();
        while (reader.Read())
        {
            list.Add(new Present
            {
                Id = reader.GetInt32(0),
                Name = reader.GetString(1),
                Description = reader.GetString(2),
                IsReserved = reader.GetBoolean(3),
                ReservedByUserId = reader.IsDBNull(4) ? null : reader.GetInt32(4)
            });
        }
        return View(list);
    }

    // GET: Admin/Create
    public IActionResult Create() => View();

    // POST: Admin/Create
    [HttpPost]
    public IActionResult Create(Present present)
    {
        if (!ModelState.IsValid) return View(present);

        using var conn = _db.GetConnection();
        var cmd = new SqlCommand(
            "INSERT INTO Presents (Name, Description, IsReserved, ReservedByUserId) VALUES (@n, @d, 0, NULL)", conn);
        cmd.Parameters.AddWithValue("@n", present.Name);
        cmd.Parameters.AddWithValue("@d", present.Description);
        cmd.ExecuteNonQuery();

        return RedirectToAction("Index");
    }

    // GET: Admin/Delete/5
    public IActionResult Delete(int id)
    {
        using var conn = _db.GetConnection();
        var cmd = new SqlCommand("DELETE FROM Presents WHERE Id=@id", conn);
        cmd.Parameters.AddWithValue("@id", id);
        cmd.ExecuteNonQuery();

        return RedirectToAction("Index");
    }
}
