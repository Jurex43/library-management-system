# 📚 Library Management System

A modern, full-featured library management system built with Blazor Server and MySQL.

## ✨ Features

### Admin Features
- 📊 **Dashboard** - Real-time statistics and analytics
- 📚 **Books Management** - Add, edit, delete books with cover images
- 👤 **Authors Analytics** - Author statistics and insights
- 📖 **Borrowed Books** - Approve requests and track borrows
- 🔄 **Returns Processing** - Quick return with history timeline
- 👥 **Member Management** - Manage library members

### Member Features
- 🏠 **Dashboard** - Personal overview
- 🔍 **Browse Books** - Search and filter available books
- 📖 **My Books** - View borrowed books and due dates
- 📝 **Borrow Requests** - Request to borrow books

## 🚀 Quick Start

### Prerequisites
- .NET 9.0 SDK
- MySQL Server
- Visual Studio 2022 or VS Code

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd LibraryManagement
   ```

2. **Configure database**
   
   Edit `LibraryManagementSystem/appsettings.json`:
   ```json
   {
     "ConnectionStrings": {
       "LibraryManagement": "Server=localhost;Database=LibraryManagement;User=root;Password=your_password;"
     }
   }
   ```

3. **Apply migrations**
   ```bash
   cd LibraryManagementSystem
   dotnet ef database update
   ```

4. **Run the application**
   ```bash
   dotnet run
   ```

5. **Open browser**
   
   Navigate to: http://localhost:5158

### Default Credentials

**Admin**
- Username: `admin`
- Password: `admin123`

**Member**
- Username: `member`
- Password: `member123`

## 🎨 Design

- **Modern UI** with gradient headers
- **Responsive design** for all devices
- **Color-coded** status indicators
- **Smooth animations** and transitions
- **Frosted glass** effects
- **Timeline views** for history

## 🗄️ Database

### Tables
- **Users** - User accounts (Admin/Member)
- **Books** - Book catalog with categories
- **Borrows** - Borrow transactions

### Migrations
```bash
# List migrations
dotnet ef migrations list

# Create migration
dotnet ef migrations add MigrationName

# Apply migrations
dotnet ef database update

# Remove last migration
dotnet ef migrations remove
```

## 📁 Project Structure

```
LibraryManagementSystem/
├── Components/
│   ├── Pages/          # Razor pages
│   └── Layout/         # Layout components
├── Features/
│   ├── Data/           # Database context and models
│   └── Services/       # Business logic
├── Migrations/         # EF Core migrations
├── wwwroot/            # Static files
│   └── uploads/        # Uploaded images
└── Program.cs          # Application entry point
```

## 🔧 Development

### Run with hot reload
```bash
dotnet watch run
```

### Build for production
```bash
dotnet publish -c Release
```

### Clean build
```bash
dotnet clean
dotnet build
```

## 🐛 Troubleshooting

### Port already in use
```powershell
netstat -ano | findstr :5158
taskkill /PID <process_id> /F
```

### Database connection error
1. Check MySQL is running: `net start MySQL80`
2. Verify connection string in `appsettings.json`
3. Run migrations: `dotnet ef database update`

### Image upload issues
- Ensure folder exists: `wwwroot/uploads/book-covers/`
- Check file size < 5MB
- Supported formats: JPG, JPEG, PNG, GIF, WEBP

## 📖 Documentation

See [COMPLETE_GUIDE.md](COMPLETE_GUIDE.md) for detailed documentation.

## 🛠️ Built With

- **Blazor Server** - Web framework
- **Entity Framework Core** - ORM
- **MySQL** - Database
- **MudBlazor** - UI components
- **BCrypt.Net** - Password hashing

## 📝 License

This project is licensed under the MIT License.

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📧 Support

For issues and questions, please open an issue on GitHub.

---

**Made with ❤️ using Blazor**
