using ListOfHomeSystem.Data;

var builder = WebApplication.CreateBuilder(args);

// Configura Kestrel para ouvir no IP externo e porta 5000
builder.WebHost.UseKestrel()
               .UseUrls("http://*:100"); // 0.0.0.0 = todos os IPs

builder.Services.AddControllersWithViews();
builder.Services.AddSingleton<DbHelper>();

var app = builder.Build();

app.UseStaticFiles();
app.UseRouting();

app.MapControllerRoute(
    name: "default",
    pattern: "{controller=Present}/{action=Index}/{id?}");


app.Run();
