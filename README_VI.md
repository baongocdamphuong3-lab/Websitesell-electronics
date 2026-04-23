# 📱 PhoneStore - ASP.NET MVC Application

## 🎯 TÓM TẮT DỰ ÁN

Đây là ứng dụng web bán điện thoại được xây dựng bằng ASP.NET Core MVC với các tính năng:
- ✅ Quản lý sản phẩm, danh mục
- ✅ Giỏ hàng và đặt hàng
- ✅ Đăng nhập/Đăng ký
- ✅ Phân quyền (Admin, Employee, Customer)
- ✅ Giao diện đẹp với Bootstrap và TailwindCSS

---

## 🚀 CÁCH CHẠY DỰ ÁN (NHANH NHẤT)

### Bước 1: Mở PowerShell trong thư mục dự án
```powershell
cd "d:\Assignment_ASP.NET-c7ff0390b6d5b428c0ed5d8368225dd86695f459\Assignment_ASP.NET-c7ff0390b6d5b428c0ed5d8368225dd86695f459\Assignment_ASP.NET"
```

### Bước 2: Chạy script
```powershell
.\RUN_SERVER.ps1
```

### Bước 3: Mở browser
Truy cập: **http://localhost:5000**

---

## 👤 TÀI KHOẢN ĐĂNG NHẬP

| Vai trò | Username | Password |
|---------|----------|----------|
| Admin | admin | 123456 |
| Employee | employee | 123456 |
| Customer | customer | 123456 |

---

## 📁 CẤU TRÚC DỰ ÁN

```
Assignment_ASP.NET/
├── Controllers/          # Các controller xử lý logic
│   ├── AuthController.cs      # Đăng nhập/Đăng ký
│   ├── CartController.cs      # Giỏ hàng
│   ├── ProductsController.cs  # Sản phẩm
│   ├── OrdersController.cs    # Đơn hàng
│   └── ...
├── Models/              # Các model (database entities)
│   ├── User.cs
│   ├── Product.cs
│   ├── Order.cs
│   └── ...
├── Views/               # Các view (giao diện)
│   ├── Auth/
│   ├── Cart/
│   ├── Products/
│   └── Shared/
│       └── _Layout.cshtml    # Layout chung
├── wwwroot/            # Static files
│   ├── css/
│   ├── js/
│   └── lib/
├── Data/               # Database context
│   └── ApplicationDbContext.cs
├── Program.cs          # Entry point
└── RUN_SERVER.ps1      # Script chạy server
```

---

## 🔧 CÁC FILE QUAN TRỌNG

### 1. RUN_SERVER.ps1
Script tự động chạy server với đầy đủ thông tin

### 2. TEST_LINKS.html
Trang test tất cả các link trong ứng dụng

### 3. HUONG_DAN_DAY_DU.md
Hướng dẫn chi tiết về:
- Cách kiểm tra hệ thống
- Chẩn đoán và sửa lỗi
- Luồng hoạt động của từng chức năng

### 4. HUONG_DAN_SUA_LOI.md
Hướng dẫn về các lỗi đã sửa và cách khắc phục

---

## ✨ TÍNH NĂNG CHÍNH

### 1. Quản lý Sản phẩm
- Xem danh sách sản phẩm
- Tìm kiếm sản phẩm
- Lọc theo danh mục
- Xem chi tiết sản phẩm
- Thêm/Sửa/Xóa sản phẩm (Admin/Employee)

### 2. Giỏ hàng
- Thêm sản phẩm vào giỏ
- Cập nhật số lượng
- Xóa sản phẩm khỏi giỏ
- Thanh toán

### 3. Đơn hàng
- Đặt hàng
- Xem lịch sử đơn hàng
- Quản lý đơn hàng (Admin/Employee)
- Cập nhật trạng thái đơn hàng

### 4. Xác thực
- Đăng ký tài khoản
- Đăng nhập
- Đăng xuất
- Phân quyền theo role

---

## 🛠️ CÔNG NGHỆ SỬ DỤNG

- **Backend:** ASP.NET Core MVC 8.0
- **Database:** SQLite (Entity Framework Core)
- **Frontend:** 
  - Bootstrap 5.3
  - TailwindCSS
  - jQuery 3.7
  - Font Awesome 6.4
- **Authentication:** Session-based

---

## 📋 CHECKLIST TRƯỚC KHI SỬ DỤNG

- [ ] Đã cài đặt .NET SDK 8.0 trở lên
- [ ] Đã chạy `RUN_SERVER.ps1`
- [ ] Server đang chạy (thấy "Now listening on...")
- [ ] Mở được trang http://localhost:5000
- [ ] Đăng nhập thành công với tài khoản demo
- [ ] Thêm sản phẩm vào giỏ hàng được

---

## 🐛 KHẮC PHỤC SỰ CỐ

### Lỗi: "This site can't be reached"
**Nguyên nhân:** Server chưa chạy

**Giải pháp:**
```powershell
.\RUN_SERVER.ps1
```

### Lỗi: "Không đăng nhập được"
**Nguyên nhân:** Sai username/password hoặc database chưa có dữ liệu

**Giải pháp:**
1. Dùng tài khoản: `customer` / `123456`
2. Kiểm tra Console (F12) xem có lỗi không
3. Xem file `HUONG_DAN_DAY_DU.md` để biết thêm chi tiết

### Lỗi: "Nút không click được"
**Nguyên nhân:** JavaScript chưa load

**Giải pháp:**
1. Hard refresh: `Ctrl + Shift + R`
2. Clear cache: `Ctrl + Shift + Delete`
3. Kiểm tra Console phải thấy: "Site.js loaded successfully"

---

## 📞 HỖ TRỢ

Nếu gặp vấn đề, hãy:

1. **Đọc file hướng dẫn:**
   - `HUONG_DAN_DAY_DU.md` - Hướng dẫn chi tiết
   - `HUONG_DAN_SUA_LOI.md` - Các lỗi đã sửa

2. **Kiểm tra:**
   - Cửa sổ PowerShell có lỗi gì không
   - Console (F12) có lỗi gì không
   - Network tab có request nào fail không

3. **Sử dụng trang test:**
   - Mở file `TEST_LINKS.html`
   - Click vào từng link để kiểm tra

---

## 📊 DATABASE

Dự án sử dụng SQLite với file database: `phonestore.db`

**Các bảng:**
- Users - Người dùng
- Roles - Vai trò
- Products - Sản phẩm
- Categories - Danh mục
- Orders - Đơn hàng
- OrderDetails - Chi tiết đơn hàng

**Seed data:** Database đã có sẵn dữ liệu mẫu

---

## 🎨 GIAO DIỆN

Giao diện được thiết kế theo phong cách hiện đại với:
- Màu chủ đạo: Đỏ (#D70018) - Theo phong cách cửa hàng điện thoại
- Responsive design - Tương thích mọi thiết bị
- Animations và transitions mượt mà
- Icons từ Font Awesome
- Typography từ Google Fonts (Inter)

---

## 📝 GHI CHÚ

- Dự án được tạo cho mục đích học tập
- Database sử dụng SQLite để dễ dàng triển khai
- Session timeout: 30 phút
- Mật khẩu được hash bằng SHA256

---

## 🚀 PHÁT TRIỂN TIẾP

Các tính năng có thể thêm:
- [ ] Quên mật khẩu
- [ ] Đổi mật khẩu
- [ ] Upload ảnh sản phẩm
- [ ] Đánh giá sản phẩm
- [ ] Wishlist
- [ ] Thống kê doanh thu
- [ ] Export đơn hàng ra Excel

---

**Phiên bản:** 1.0.0  
**Ngày cập nhật:** 02/02/2026  
**Tác giả:** Assignment ASP.NET Team
