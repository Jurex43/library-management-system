using LibraryManagementSystem.Features.Data.Models;
using LibraryManagementSystem.Features.Data.Enums;
using Microsoft.JSInterop;
using System.Text.Json;

namespace LibraryManagementSystem.Features.Services.Implementations
{
    public class AuthStateService
    {
        private User? _currentUser;
        private readonly IJSRuntime _jsRuntime;
        private const string StorageKey = "library_user";
        private bool _isInitialized = false;
        private TaskCompletionSource<bool>? _initializationTask;

        public event Action? OnAuthStateChanged;

        public AuthStateService(IJSRuntime jsRuntime)
        {
            _jsRuntime = jsRuntime;
        }

        public User? CurrentUser
        {
            get => _currentUser;
            private set
            {
                _currentUser = value;
                OnAuthStateChanged?.Invoke();
            }
        }

        public bool IsAuthenticated => CurrentUser != null;

        public bool IsAdmin => CurrentUser?.Role == UserRole.Admin;

        public bool IsMember => CurrentUser?.Role == UserRole.Member;

        public bool IsInitialized => _isInitialized;

        public async Task<bool> EnsureInitializedAsync()
        {
            if (_isInitialized)
                return true;

            if (_initializationTask != null)
                return await _initializationTask.Task;

            _initializationTask = new TaskCompletionSource<bool>();

            try
            {
                await InitializeAsync();
                _initializationTask.SetResult(true);
                return true;
            }
            catch
            {
                _initializationTask.SetResult(false);
                return false;
            }
            finally
            {
                _initializationTask = null;
            }
        }

        public async Task InitializeAsync()
        {
            if (_isInitialized)
                return;

            try
            {
                var userJson = await _jsRuntime.InvokeAsync<string>("localStorage.getItem", StorageKey);
                if (!string.IsNullOrEmpty(userJson))
                {
                    var user = JsonSerializer.Deserialize<User>(userJson, new JsonSerializerOptions
                    {
                        PropertyNameCaseInsensitive = true
                    });
                    if (user != null)
                    {
                        _currentUser = user;
                        OnAuthStateChanged?.Invoke();
                    }
                }
            }
            catch (Exception ex)
            {
                Console.WriteLine($"Error initializing auth state: {ex.Message}");
                // If something goes wrong, just proceed without restoring user
            }
            finally
            {
                _isInitialized = true;
            }
        }

        public async Task SetUserAsync(User user)
        {
            CurrentUser = user;
            try
            {
                var userJson = JsonSerializer.Serialize(user);
                await _jsRuntime.InvokeVoidAsync("localStorage.setItem", StorageKey, userJson);
            }
            catch (Exception ex)
            {
                Console.WriteLine($"Error saving user to localStorage: {ex.Message}");
                // Ignore localStorage errors
            }
        }

        public async Task LogoutAsync()
        {
            CurrentUser = null;
            try
            {
                await _jsRuntime.InvokeVoidAsync("localStorage.removeItem", StorageKey);
            }
            catch (Exception ex)
            {
                Console.WriteLine($"Error removing user from localStorage: {ex.Message}");
                // Ignore localStorage errors
            }
        }

        public string GetDashboardRoute()
        {
            if (CurrentUser == null)
                return "/login";

            return CurrentUser.Role == UserRole.Admin 
                ? "/admin-dashboard" 
                : "/member-dashboard";
        }

        // Backward compatibility methods
        public void SetUser(User user)
        {
            _ = SetUserAsync(user);
        }

        public void Logout()
        {
            _ = LogoutAsync();
        }
    }
}
