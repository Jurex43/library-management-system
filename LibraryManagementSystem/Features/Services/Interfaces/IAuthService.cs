using LibraryManagementSystem.Features.Data.Models;

namespace LibraryManagementSystem.Features.Services.Interfaces
{
    public interface IAuthService
    {
        Task<User?> LoginAsync(string username, string password, string role);
        Task<User?> RegisterAsync(string fullName, string email, string username, string password, string role);
        Task<bool> UsernameExistsAsync(string username);
        Task<bool> EmailExistsAsync(string email);
    }
}
