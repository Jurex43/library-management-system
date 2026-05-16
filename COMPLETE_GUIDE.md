# 📚 Library Management System - Complete Guide

## 🚀 Quick Start

### Start Application
```bash
cd LibraryManagementSystem
dotnet run
```

**URL**: http://localhost:5158

### Login Credentials
**Admin**
- Username: `admin`
- Password: `admin123`

**Member**
- Username: `member`
- Password: `member123`

---

## 🗂️ System Structure

### Admin Features
```
OVERVIEW
├── Dashboard [Live] - Real-time statistics and analytics

MANAGEMENT
├── Books - Add, edit, delete books with cover images
├── Authors [Insights] - Author analytics and statistics
├── Borrowed Books [Manage] - Approve requests, track borrows
└── Returns [Process] - Quick return processing and history
```

### Member Features
```
OVERVIEW
├── Dashboard - Member overview
└── Browse Books [New] - Search and borrow books

MY LIBRARY
└── My Books - View borrowed books and due dates
```

---

## 📊 Features Overview

### Books Management
- ✅ Add/Edit/Delete books
- ✅ Upload cover images (JPG, PNG, GIF, WEBP)
- ✅ Dynamic categories
- ✅ ISBN validation
- ✅ Stock tracking

### Authors Analytics
- ✅ Author statistics
- ✅ Popularity metrics
- ✅ Trending authors
- ✅ Book collections per author
- ✅ Category insights

### Borrowed Books
- ✅ Approve/reject requests
- ✅ Track active borrows
- ✅ Monitor overdue books
- ✅ Process returns
- ✅ Member information

### Returns Processing
- ✅ Quick return (scan ISBN)
- ✅ Pending returns queue
- ✅ Return history timeline
- ✅ Statistics (today, week, late)

### Member Features
- ✅ Browse available books
- ✅ Search and filter
- ✅ Borrow requests
- ✅ View borrowed books
- ✅ Check due dates

---

## 🎨 Design Features

### Color Themes
- **Dashboard**: Purple gradient
- **Books**: Blue theme
- **Authors**: Purple theme
- **Borrowed Books**: Blue theme
- **Returns**: Green theme

### UI Elements
- ✅ Gradient headers
- ✅ Frosted glass effects
- ✅ Smooth animations
- ✅ Responsive design
- ✅ Color-coded status
- ✅ Progress bars
- ✅ Timeline views

---

## 🗄️ Database

### Tables
- **Users** - Admin and member accounts
- **Books** - Book catalog
- **Borrows** - Borrow transactions

### Connection
Edit `LibraryManagementSystem/appsettings.json`:
```json
{
  "ConnectionStrings": {
    "LibraryManagement": "Server=localhost;Database=LibraryManagement;User=root;Password=your_password;"
  }
}
```

### Migrations
```bash
# Check status
dotnet ef migrations list --project LibraryManagementSystem

# Apply migrations
dotnet ef database update --project LibraryManagementSystem

# Create new migration
dotnet ef migrations add MigrationName --project LibraryManagementSystem
```

---

## 🐛 Troubleshooting

### Application Won't Start
```bash
# Stop existing instances
Get-Process -Name "LibraryManagementSystem" | Stop-Process -Force

# Rebuild
cd LibraryManagementSystem
dotnet clean
dotnet build
dotnet run
```

### Database Errors
```bash
# Update database
dotnet ef database update --project LibraryManagementSystem

# Check MySQL is running
net start MySQL80
```

### Port Already in Use
```powershell
# Find process
netstat -ano | findstr :5158

# Kill process
taskkill /PID <process_id> /F
```

### Images Not Uploading
- Check folder exists: `LibraryManagementSystem/wwwroot/uploads/book-covers/`
- Verify file size < 5MB
- Supported formats: JPG, JPEG, PNG, GIF, WEBP

---

## 📁 Project Structure

```
LibraryManagementSystem/
├── Components/
│   ├── Pages/
│   │   ├── Admin/
│   │   │   ├── Authors.razor - Author analytics
│   │   │   ├── BookFormDialog.razor - Add/Edit book form
│   │   │   ├── BorrowedBooks.razor - Borrow management
│   │   │   ├── ManageBooks.razor - Books list
│   │   │   ├── ManageMembers.razor - Member management
│   │   │   └── Returns.razor - Return processing
│   │   ├── Member/
│   │   │   ├── BorrowBooks.razor - Browse books
│   │   │   ├── BorrowDialog.razor - Borrow confirmation
│   │   │   └── MyBorrowedBooks.razor - My books
│   │   ├── Auth/
│   │   │   ├── Login.razor - Login page
│   │   │   └── Register.razor - Registration
│   │   ├── HomeAdmin.razor - Admin dashboard
│   │   └── HomeMember.razor - Member dashboard
│   └── Layout/
│       └── MainLayout.razor - Sidebar navigation
├── Features/
│   ├── Data/
│   │   ├── AppDbContext.cs - Database context
│   │   ├── Models/ - Data models
│   │   └── Enums/ - Enumerations
│   └── Services/
│       └── Implementations/ - Business logic
├── Migrations/ - Database migrations
├── wwwroot/
│   └── uploads/
│       └── book-covers/ - Book cover images
├── appsettings.json - Configuration
└── Program.cs - Application entry point
```

---

## 🔐 Authentication

### Features
- ✅ Secure login/register
- ✅ Role-based access (Admin/Member)
- ✅ Session persistence (localStorage)
- ✅ No auto-logout on refresh
- ✅ Password hashing (BCrypt)

### User Roles
- **Admin**: Full system access
- **Member**: Browse and borrow books

---

## 📝 Development

### Run in Development
```bash
dotnet run
```

### Run with Watch (Auto-restart)
```bash
dotnet watch run
```

### Build for Production
```bash
dotnet publish -c Release
```

---

## ✅ System Status

### Working Features
- ✅ Authentication & Authorization
- ✅ Book Management (CRUD)
- ✅ Author Analytics
- ✅ Borrow Management
- ✅ Return Processing
- ✅ Member Dashboard
- ✅ Admin Dashboard
- ✅ Image Upload
- ✅ Search & Filter
- ✅ Responsive Design

### Database
- ✅ MySQL connected
- ✅ Migrations applied
- ✅ Tables created
- ✅ Seeded data loaded

---

## 🎯 Best Practices

### For Admins
1. Regularly check pending requests
2. Monitor overdue books
3. Process returns promptly
4. Review author analytics
5. Maintain book stock

### For Development
1. Always test after changes
2. Run migrations before deployment
3. Backup database regularly
4. Keep dependencies updated
5. Follow naming conventions

---

## 📞 Support

### Check Logs
- Console output
- `LibraryManagementSystem/app.log`
- `LibraryManagementSystem/error.log`
- Browser console (F12)

### Common Issues
1. **Port busy**: Kill process or change port
2. **Database error**: Check MySQL and connection string
3. **Migration error**: Run `dotnet ef database update`
4. **Image upload**: Check folder permissions

---

## 🎉 You're All Set!

Your Library Management System is fully functional with:
- ✅ Beautiful modern design
- ✅ Complete admin features
- ✅ Member self-service
- ✅ Analytics and insights
- ✅ No redundant code
- ✅ Clean architecture

**Enjoy managing your library!** 📚✨
