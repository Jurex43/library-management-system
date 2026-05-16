using LibraryManagementSystem.Features.Data;
using LibraryManagementSystem.Features.Data.Models;
using LibraryManagementSystem.Features.Data.Enums;
using LibraryManagementSystem.Features.Services.Interfaces;
using Microsoft.EntityFrameworkCore;

namespace LibraryManagementSystem.Features.Services.Implementations
{
    public class AuthService : IAuthService
    {
        private readonly IDbContextFactory<AppDbContext> _dbFactory;

        public AuthService(IDbContextFactory<AppDbContext> dbFactory)
        {
            _dbFactory = dbFactory;
        }

        public async Task<User?> LoginAsync(string username, string password, string role)
        {
            var userRole = role.ToLower() == "admin" ? UserRole.Admin : UserRole.Member;
            
            using var context = await _dbFactory.CreateDbContextAsync();
            var user = await context.Users
                .FirstOrDefaultAsync(u => u.Username == username && u.Role == userRole && u.IsActive);

            if (user == null)
                return null;

            if (!BCrypt.Net.BCrypt.Verify(password, user.PasswordHash))
                return null;

            user.LastLoginAt = DateTime.UtcNow;
            await context.SaveChangesAsync();

            return user;
        }

        public async Task<User?> RegisterAsync(string fullName, string email, string username, string password, string role)
        {
            if (await UsernameExistsAsync(username))
                return null;

            if (await EmailExistsAsync(email))
                return null;

            var userRole = role.ToLower() == "admin" ? UserRole.Admin : UserRole.Member;

            using var context = await _dbFactory.CreateDbContextAsync();
            var user = new User
            {
                FullName = fullName,
                Email = email,
                Username = username,
                PasswordHash = BCrypt.Net.BCrypt.HashPassword(password),
                Role = userRole,
                IsActive = true,
                CreatedAt = DateTime.UtcNow
            };

            context.Users.Add(user);
            await context.SaveChangesAsync();

            return user;
        }

        public async Task<bool> UsernameExistsAsync(string username)
        {
            using var context = await _dbFactory.CreateDbContextAsync();
            return await context.Users.AnyAsync(u => u.Username == username);
        }

        public async Task<bool> EmailExistsAsync(string email)
        {
            using var context = await _dbFactory.CreateDbContextAsync();
            return await context.Users.AnyAsync(u => u.Email == email);
        }
    }
}
