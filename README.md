# 🛒 PHONESTORE - E-COMMERCE WEBSITE

Ứng dụng web thương mại điện tử bán điện thoại được xây dựng với **ASP.NET Core 9.0 MVC**.

![Status](https://img.shields.io/badge/Status-Complete-success)
![Version](https://img.shields.io/badge/Version-1.0-blue)
![.NET](https://img.shields.io/badge/.NET-9.0-purple)
![Database](https://img.shields.io/badge/Database-SQLite-green)

---

## 🚀 CÁCH CHẠY NHANH NHẤT

### Cách 1: Dùng Script Tự Động (Khuyến nghị)
```powershell
cd Assignment_ASP.NET
.\run.ps1
```

### Cách 2: Chạy Thủ Công
```powershell
cd Assignment_ASP.NET
dotnet restore
dotnet ef database update
dotnet run
```

Sau đó mở: **http://localhost:5215**

---

## 📋 YÊU CẦU HỆ THỐNG

- ✅ .NET 9.0 SDK
- ✅ Visual Studio Code / Visual Studio 2022
- ✅ PowerShell (Windows)

**Không cần:**
- ❌ SQL Server
- ❌ MySQL
- ❌ PostgreSQL

*(Dự án sử dụng SQLite - database nhúng, không cần cài đặt)*

---

## 🔑 ĐĂNG NHẬP

### Admin (Quản trị viên)
```
Username: admin
Password: 123456
```

### Employee (Nhân viên)
```
Username: employee
Password: 123456
```

### Customer (Khách hàng)
```
Username: customer
Password: 123456
```

---

## ✨ TÍNH NĂNG

### 👥 Quản Lý Người Dùng
- Đăng ký/Đăng nhập
- Phân quyền (Admin, Employee, Customer)
- Quản lý profile
- Đổi mật khẩu

### 📦 Quản Lý Sản Phẩm
- CRUD sản phẩm
- Tìm kiếm, lọc, sắp xếp
- Upload ảnh (URL)
- Quản lý tồn kho

### 🏷️ Quản Lý Danh Mục
- CRUD danh mục
- Kiểm tra danh mục trước khi xóa
- Live preview khi tạo mới

### 🛒 Giỏ Hàng & Thanh Toán
- Thêm/xóa/cập nhật giỏ hàng
- Session-based cart
- Checkout với địa chỉ giao hàng
- Tính tổng tự động

### 📋 Quản Lý Đơn Hàng
- Xem danh sách đơn hàng
- Lọc theo trạng thái
- Cập nhật trạng thái
- Hủy đơn hàng
- Tự động cập nhật tồn kho

---

## 🏗️ KIẾN TRÚC

### Backend
```
ASP.NET Core 9.0 MVC
├── Controllers (7 controllers)
├── Models (7 models)
├── Data (DbContext + Seed Data)
└── Session Authentication
```

### Frontend
```
Razor Views
├── 28 Views
├── Bootstrap 5
├── Font Awesome 6
├── Custom CSS Design System
└── Responsive Design
```

### Database
```
SQLite + Entity Framework Core
├── Code-First Migrations
├── Auto Seed Data
└── Relationships & Constraints
```

---

## 📁 CẤU TRÚC DỰ ÁN

```
Assignment_ASP.NET/
│
├── Controllers/          # 7 Controllers
├── Models/              # 7 Models
├── Views/               # 28 Views
├── Data/                # DbContext
├── wwwroot/             # Static files
│   ├── css/
│   ├── js/
│   └── images/
│
├── Migrations/          # EF Migrations
├── appsettings.json     # Configuration
├── Program.cs           # App entry point
│
├── run.ps1             # Auto setup script
├── SETUP_GUIDE.md      # Detailed guide
└── README.md           # This file
```

---

## 🎨 THIẾT KẾ

- ✨ Modern UI với gradient backgrounds
- ✨ Glass morphism effects
- ✨ Smooth animations
- ✨ Responsive cho mobile/tablet/desktop
- ✨ Empty states
- ✨ Form validation
- ✨ Success/Error toast messages

---

## 🔐 BẢO MẬT

- ✅ SHA256 Password Hashing
- ✅ Session-Based Authentication
- ✅ Role-Based Authorization
- ✅ CSRF Protection
- ✅ HTTPS Redirect
- ✅ Secure Cookies

---

## 📊 DATABASE SCHEMA

### Tables:
1. **Roles** - Vai trò người dùng
2. **Users** - Thông tin người dùng
3. **Categories** - Danh mục sản phẩm
4. **Products** - Sản phẩm
5. **Orders** - Đơn hàng
6. **OrderDetails** - Chi tiết đơn hàng

### Seed Data:
- 3 Roles
- 3 Users
- 2 Categories
- 15 Products

---

## 📚 TÀI LIỆU

| File | Mô tả |
|------|-------|
| **SETUP_GUIDE.md** | Hướng dẫn setup chi tiết |
| **COMPLETE_100_PERCENT.md** | Báo cáo hoàn thành 100% |
| **CONTROLLERS_DOCUMENTATION.md** | Chi tiết controllers |
| **VIEWS_GUIDE.md** | Hướng dẫn views |
| **FIX_AND_RUN.md** | Troubleshooting |

---

## 🛠️ TROUBLESHOOTING

### Lỗi: "File being used by another process"
```powershell
# Đóng tất cả terminal và VS Code
# Mở lại và chạy script run.ps1
```

### Lỗi: "dotnet ef not found"
```powershell
dotnet tool install --global dotnet-ef --version 9.0.0
```

### Lỗi: "Migration already exists"
```powershell
Remove-Item Migrations -Recurse -Force
dotnet ef migrations add InitialCreate
```

Xem thêm trong **SETUP_GUIDE.md**

---

## 📸 SCREENSHOTS

Xem folder `/screenshots` hoặc chạy ứng dụng để trải nghiệm!

---

## 🚀 TECHNOLOGY STACK

| Category | Technology |
|----------|-----------|
| **Framework** | ASP.NET Core 9.0 MVC |
| **Language** | C# 12.0 |
| **Database** | SQLite |
| **ORM** | Entity Framework Core 9.0 |
| **Frontend** | Razor Pages, Bootstrap 5 |
| **Icons** | Font Awesome 6 |
| **Auth** | Session-based |
| **Hosting** | IIS, Azure, Docker ready |

---

## 📈 PHÁT TRIỂN TIẾP

Có thể thêm:
- [ ] Upload ảnh thực (không chỉ URL)
- [ ] Phân trang cho danh sách
- [ ] Email notifications
- [ ] Payment gateway integration
- [ ] Product reviews & ratings
- [ ] Wishlist
- [ ] Order tracking
- [ ] Admin dashboard với charts

---

## 👨‍💻 TÁC GIẢ

**Dự án:** PhoneStore E-Commerce  
**Ngày hoàn thành:** 30/11/2025  
**Version:** 1.0 Final Complete  
**Technology:** ASP.NET Core 9.0 MVC

---

## 📄 LICENSE

This project is for educational purposes.

---

## 🎯 KẾT LUẬN

Dự án đã hoàn thành **100%** với:
- ✅ 7 Controllers đầy đủ chức năng
- ✅ 28 Views hiện đại, responsive
- ✅ Database với seed data
- ✅ Authentication & Authorization
- ✅ Shopping cart system
- ✅ Full CRUD operations
- ✅ Beautiful UI/UX
- ✅ Production ready

**Sẵn sàng chạy ngay bây giờ!** 🚀

---

**Made with ❤️ using ASP.NET Core**