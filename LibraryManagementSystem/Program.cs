using LibraryManagementSystem.Components;
using LibraryManagementSystem.Features.Data;
using LibraryManagementSystem.Features.Services.Interfaces;
using LibraryManagementSystem.Features.Services.Implementations;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Logging.Abstractions;
using MudBlazor.Services;

var builder = WebApplication.CreateBuilder(args);

// Add services to the container.
builder.Services.AddRazorComponents()
    .AddInteractiveServerComponents();

//MudBlazor
builder.Services.AddMudServices();

// Register services
builder.Services.AddScoped<IAuthService, AuthService>();
builder.Services.AddScoped<AuthStateService>();

//Connection string for the database, you can change it to your own connection string in appsettings.json file
var connectionString = builder.Configuration.GetConnectionString("LibraryManagement");

// Register ONLY DbContextFactory - this works for both components and services
builder.Services.AddDbContextFactory<AppDbContext>(options =>
{
    if (!string.IsNullOrEmpty(connectionString))
    {
        options.UseMySql(
            connectionString,
            ServerVersion.AutoDetect(connectionString),
            mySqlOptions => mySqlOptions.EnableRetryOnFailure()
        );
    }
    else
    {
        // Use in-memory database for development if no connection string
        options.UseInMemoryDatabase("LibraryManagementInMemory");
    }
});

var app = builder.Build();

// Initialize database
await InitializeDatabaseAsync(app);

static async Task InitializeDatabaseAsync(WebApplication webApp)
{
    using var scope = webApp.Services.CreateScope();
    var services = scope.ServiceProvider;
    var logger = services.GetService<ILogger<Program>>() ?? NullLogger<Program>.Instance;
    try
    {
        // Use the factory to create a DbContext instance
        var contextFactory = services.GetRequiredService<IDbContextFactory<AppDbContext>>();
        using var context = await contextFactory.CreateDbContextAsync();
        
        // Ensure database is created and apply migrations
        if (context.Database.IsRelational())
        {
            logger.LogInformation("Checking database connection...");
            await context.Database.MigrateAsync();
            logger.LogInformation("Database migrations applied successfully.");
        }
        else
        {
            // For in-memory database, ensure it's created
            logger.LogInformation("Creating in-memory database...");
            await context.Database.EnsureCreatedAsync();
            logger.LogInformation("In-memory database created successfully.");
        }
    }
    catch (Exception ex)
    {
        logger.LogError(ex, "An error occurred while initializing the database. Error: {Message}", ex.Message);
        
        // Don't throw - allow app to start even if database fails
    }
}


// Configure the HTTP request pipeline.
if (!app.Environment.IsDevelopment())
{
    app.UseExceptionHandler("/Error", createScopeForErrors: true);
    // The default HSTS value is 30 days. You may want to change this for production scenarios, see https://aka.ms/aspnetcore-hsts.
    app.UseHsts();
}

app.UseStaticFiles(); // Enable serving static files from wwwroot

app.UseAntiforgery();

app.MapStaticAssets();
app.MapRazorComponents<App>()
    .AddInteractiveServerRenderMode();

app.Run();
