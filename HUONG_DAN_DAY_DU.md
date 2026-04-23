# 🔧 HƯỚNG DẪN KIỂM TRA VÀ SỬA LỖI TOÀN BỘ HỆ THỐNG

## ✅ CÁC THAY ĐỔI ĐÃ THỰC HIỆN

### 1. Sửa lỗi JavaScript không load
**File đã sửa:** `Views/Shared/_Layout.cshtml`

```html
<!-- Thay đổi từ local files sang CDN -->
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
```

**Lý do:** Đảm bảo jQuery và Bootstrap luôn load được, không bị lỗi 404

### 2. Cập nhật Cart Badge
**File đã sửa:** `Views/Shared/_Layout.cshtml`

Thay đổi từ hiển thị cố định "0" sang đọc từ Session:
```csharp
@{
    var cartJson = Context.Session.GetString("Cart");
    var cartCount = 0;
    if (!string.IsNullOrEmpty(cartJson))
    {
        var cart = System.Text.Json.JsonSerializer.Deserialize<List<dynamic>>(cartJson);
        cartCount = cart?.Count ?? 0;
    }
}
<span class="cart-badge">@cartCount</span>
```

### 3. Thêm JavaScript xử lý
**File đã sửa:** `wwwroot/js/site.js`

Thêm code để log events và đảm bảo forms hoạt động:
```javascript
$(document).ready(function() {
    console.log('Site.js loaded successfully');
    
    $('form').on('submit', function(e) {
        console.log('Form submitted:', $(this).attr('action'));
    });
    
    $('.btn').on('click', function() {
        console.log('Button clicked:', $(this).text());
    });
});
```

### 4. Tạo script chạy server
**File mới:** `RUN_SERVER.ps1`

Script tự động:
- Dừng tất cả dotnet processes cũ
- Kiểm tra file project
- Hiển thị thông tin đăng nhập
- Chạy server trên port 5000 và 5001

---

## 🧪 CÁCH KIỂM TRA HỆ THỐNG

### Bước 1: Kiểm tra Server đang chạy

1. **Tìm cửa sổ PowerShell** có tiêu đề "PHONESTORE - STARTING SERVER"
2. **Xem output** trong cửa sổ đó:
   - Nếu thấy "Now listening on: http://localhost:5000" → Server đang chạy ✅
   - Nếu thấy lỗi → Chụp màn hình và báo cho tôi

### Bước 2: Mở trang Test Links

Tôi đã tạo file `TEST_LINKS.html` để bạn kiểm tra tất cả các link.

**Cách sử dụng:**
1. File này sẽ tự động mở trong browser
2. Click vào từng link để kiểm tra:
   - ✅ **Trang chủ** - Phải hiển thị danh sách sản phẩm
   - ✅ **Đăng nhập** - Phải hiển thị form đăng nhập
   - ✅ **Đăng ký** - Phải hiển thị form đăng ký
   - ✅ **Giỏ hàng** - Phải hiển thị giỏ hàng (có thể trống)

### Bước 3: Test chức năng Đăng nhập

1. **Mở trang đăng nhập:** http://localhost:5000/Auth/Login
2. **Nhập thông tin:**
   - Username: `customer`
   - Password: `123456`
3. **Click "Đăng nhập"**
4. **Kiểm tra:**
   - Phải chuyển về trang chủ
   - Góc phải trên phải hiển thị tên user
   - Thay vì "Đăng nhập" phải hiển thị dropdown với tên user

### Bước 4: Test chức năng Thêm giỏ hàng

**SAU KHI ĐĂNG NHẬP:**
1. Vào trang chủ
2. Tìm một sản phẩm
3. Click nút **"Thêm giỏ hàng"** (màu xanh)
4. **Kiểm tra:**
   - Phải hiển thị thông báo "Đã thêm sản phẩm vào giỏ hàng!"
   - Số trên icon giỏ hàng phải tăng lên
   - Phải chuyển đến trang giỏ hàng

### Bước 5: Kiểm tra Console (Developer Tools)

1. **Nhấn F12** trong browser
2. **Chuyển sang tab Console**
3. **Kiểm tra:**
   - Phải thấy: `Site.js loaded successfully`
   - Khi click nút phải thấy: `Button clicked: ...`
   - Khi submit form phải thấy: `Form submitted: ...`
   - **KHÔNG được có lỗi màu đỏ**

---

## 🔍 CHẨN ĐOÁN VẤN ĐỀ

### Vấn đề 1: "Không vào được trang"

**Triệu chứng:** Browser hiển thị "This site can't be reached"

**Nguyên nhân:** Server chưa chạy hoặc đã bị dừng

**Giải pháp:**
```powershell
# Chạy lại server
cd "d:\Assignment_ASP.NET-c7ff0390b6d5b428c0ed5d8368225dd86695f459\Assignment_ASP.NET-c7ff0390b6d5b428c0ed5d8368225dd86695f459\Assignment_ASP.NET"
.\RUN_SERVER.ps1
```

### Vấn đề 2: "Không đăng nhập được"

**Triệu chứng:** Nhập username/password nhưng không chuyển trang

**Kiểm tra:**
1. **Mở Console (F12)** → Xem có lỗi không?
2. **Kiểm tra Network tab:**
   - Có request POST đến `/Auth/Login` không?
   - Status code là gì? (200 = OK, 404 = Not Found, 500 = Server Error)

**Giải pháp:**
- Nếu status 404: AuthController không tồn tại → Kiểm tra file
- Nếu status 500: Lỗi server → Xem console trong PowerShell
- Nếu không có request: JavaScript không hoạt động → Clear cache (Ctrl+Shift+Delete)

### Vấn đề 3: "Không thêm được vào giỏ hàng"

**Triệu chứng:** Click "Thêm giỏ hàng" nhưng không có gì xảy ra

**Nguyên nhân có thể:**
1. Chưa đăng nhập
2. Form không submit
3. CartController có lỗi

**Giải pháp:**
1. **Đăng nhập trước** (bắt buộc)
2. **Kiểm tra Console:**
   - Phải thấy "Form submitted: /Cart/AddToCart"
   - Nếu không thấy → JavaScript chưa load
3. **Kiểm tra Network:**
   - Phải có POST request đến `/Cart/AddToCart`
   - Status phải là 302 (Redirect) hoặc 200 (OK)

### Vấn đề 4: "Nút không click được"

**Triệu chứng:** Click vào nút nhưng không có phản ứng

**Nguyên nhân:** CSS có thể đè lên nút, hoặc JavaScript chưa load

**Giải pháp:**
1. **Hard refresh:** Ctrl + Shift + R
2. **Clear cache:** Ctrl + Shift + Delete
3. **Kiểm tra Console:** Phải thấy "Site.js loaded successfully"
4. **Thử click chuột phải vào nút** → Inspect → Xem có lỗi CSS không

---

## 📊 LUỒNG HOẠT ĐỘNG CHUẨN

### Luồng Đăng nhập
```
1. User vào /Auth/Login
2. Nhập username + password
3. Click "Đăng nhập"
4. Form submit POST đến /Auth/Login
5. AuthController kiểm tra:
   - Username có tồn tại?
   - Password có đúng?
6. Nếu đúng:
   - Lưu thông tin vào Session
   - Redirect về trang chủ
   - Hiển thị thông báo "Chào mừng..."
7. Nếu sai:
   - Hiển thị lỗi "Tên đăng nhập hoặc mật khẩu không đúng"
```

### Luồng Thêm giỏ hàng
```
1. User PHẢI đăng nhập trước
2. Vào trang sản phẩm
3. Click "Thêm giỏ hàng"
4. Form submit POST đến /Cart/AddToCart
5. CartController:
   - Kiểm tra sản phẩm có tồn tại?
   - Kiểm tra số lượng trong kho
   - Lấy giỏ hàng từ Session
   - Thêm sản phẩm vào giỏ
   - Lưu lại Session
6. Redirect về /Cart
7. Hiển thị thông báo "Đã thêm..."
8. Cart badge cập nhật số lượng
```

---

## 🚀 CÁCH CHẠY LẠI SERVER

### Cách 1: Dùng script (Khuyến nghị)
```powershell
cd "d:\Assignment_ASP.NET-c7ff0390b6d5b428c0ed5d8368225dd86695f459\Assignment_ASP.NET-c7ff0390b6d5b428c0ed5d8368225dd86695f459\Assignment_ASP.NET"
.\RUN_SERVER.ps1
```

### Cách 2: Chạy thủ công
```powershell
# Dừng tất cả
Get-Process dotnet -ErrorAction SilentlyContinue | Stop-Process -Force

# Chuyển đến thư mục
cd "d:\Assignment_ASP.NET-c7ff0390b6d5b428c0ed5d8368225dd86695f459\Assignment_ASP.NET-c7ff0390b6d5b428c0ed5d8368225dd86695f459\Assignment_ASP.NET"

# Chạy
dotnet run --urls "http://localhost:5000;https://localhost:5001"
```

---

## 📝 CHECKLIST KIỂM TRA

Hãy làm theo checklist này để đảm bảo mọi thứ hoạt động:

- [ ] **Server đang chạy** - Có cửa sổ PowerShell hiển thị "Now listening on..."
- [ ] **Trang chủ mở được** - http://localhost:5000 hiển thị sản phẩm
- [ ] **Trang đăng nhập mở được** - http://localhost:5000/Auth/Login hiển thị form
- [ ] **Console không có lỗi** - F12 → Console → Thấy "Site.js loaded successfully"
- [ ] **Đăng nhập thành công** - Dùng customer/123456 → Chuyển về trang chủ
- [ ] **Hiển thị tên user** - Góc phải trên hiển thị tên sau khi đăng nhập
- [ ] **Thêm giỏ hàng được** - Click "Thêm giỏ hàng" → Chuyển đến trang giỏ hàng
- [ ] **Cart badge cập nhật** - Số trên icon giỏ hàng tăng lên

---

## 🆘 NẾU VẪN KHÔNG HOẠT ĐỘNG

Nếu sau khi làm theo tất cả các bước trên mà vẫn không hoạt động, hãy:

1. **Chụp màn hình:**
   - Cửa sổ PowerShell (server)
   - Browser (trang web)
   - Console trong Developer Tools (F12)
   - Network tab trong Developer Tools

2. **Gửi cho tôi thông tin:**
   - Bạn đang ở bước nào?
   - Thông báo lỗi cụ thể là gì?
   - Có lỗi nào trong Console không?
   - Status code của request là gì?

3. **Thử các port khác:**
   - https://localhost:5001
   - http://localhost:7000
   - https://localhost:7001

---

## 📞 LIÊN HỆ HỖ TRỢ

Nếu cần hỗ trợ thêm, hãy cung cấp:
- Screenshot của lỗi
- Nội dung trong Console (F12)
- Output trong cửa sổ PowerShell
- Bước bạn đang thực hiện

Tôi sẽ giúp bạn khắc phục ngay!
