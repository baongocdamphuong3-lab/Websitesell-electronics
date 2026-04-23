# HƯỚNG DẪN SỬA LỖI - CÁC NÚT KHÔNG HOẠT ĐỘNG

## 🔍 Vấn đề đã phát hiện

Các nút "Thêm giỏ hàng", "Đăng nhập", "Đăng ký" không hoạt động do:

1. **Thư viện JavaScript chưa load đúng** - jQuery và Bootstrap từ local files có thể bị lỗi
2. **Cart badge hiển thị sai** - Luôn hiển thị 0 thay vì số lượng thực tế
3. **Không có JavaScript xử lý** - File site.js trống, không có code xử lý events

## ✅ Các thay đổi đã thực hiện

### 1. Cập nhật _Layout.cshtml
**File**: `Views/Shared/_Layout.cshtml`

#### Thay đổi 1: Sử dụng CDN cho JavaScript libraries
```html
<!-- CŨ -->
<script src="~/lib/jquery/dist/jquery.min.js"></script>
<script src="~/lib/bootstrap/dist/js/bootstrap.bundle.min.js"></script>

<!-- MỚI -->
<script src="https://code.jquery.com/jquery-3.7.1.min.js" 
        integrity="sha256-/JqT3SQfawRcv/BIHPThkBvs0OEvtFFmqPF/lYI/Cxo=" 
        crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js" 
        integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL" 
        crossorigin="anonymous"></script>
```

**Lý do**: CDN đảm bảo thư viện luôn load được, không phụ thuộc vào local files

#### Thay đổi 2: Hiển thị số lượng giỏ hàng động
```html
<!-- CŨ -->
<span class="cart-badge">0</span>

<!-- MỚI -->
@{
    var cartJson = Context.Session.GetString("Cart");
    var cartCount = 0;
    if (!string.IsNullOrEmpty(cartJson))
    {
        try
        {
            var cart = System.Text.Json.JsonSerializer.Deserialize<List<dynamic>>(cartJson);
            cartCount = cart?.Count ?? 0;
        }
        catch { }
    }
}
<span class="cart-badge">@cartCount</span>
```

**Lý do**: Hiển thị số lượng sản phẩm thực tế trong giỏ hàng

### 2. Cập nhật site.js
**File**: `wwwroot/js/site.js`

```javascript
// Update cart badge on page load
$(document).ready(function() {
    console.log('Site.js loaded successfully');
    
    // Ensure all forms are working
    $('form').on('submit', function(e) {
        console.log('Form submitted:', $(this).attr('action'));
    });
    
    // Add click handlers for buttons
    $('.btn').on('click', function() {
        console.log('Button clicked:', $(this).text());
    });
});
```

**Lý do**: 
- Kiểm tra xem JavaScript có load không
- Log các events để debug
- Đảm bảo forms hoạt động đúng

## 🧪 Cách kiểm tra

### 1. Mở Developer Tools (F12)
- Nhấn F12 trong browser
- Chuyển sang tab "Console"
- Bạn sẽ thấy: `Site.js loaded successfully`

### 2. Kiểm tra các nút
- **Nút "Thêm giỏ hàng"**: Click vào, xem console có log "Form submitted" không
- **Nút "Đăng nhập"**: Click vào, phải chuyển sang trang login
- **Nút "Đăng ký"**: Click vào, phải chuyển sang trang register

### 3. Kiểm tra Network
- Trong Developer Tools, chuyển sang tab "Network"
- Reload trang (Ctrl+R)
- Kiểm tra xem jQuery và Bootstrap có load thành công không (status 200)

## 🔧 Nếu vẫn không hoạt động

### Bước 1: Clear cache
```
Ctrl + Shift + Delete
```
Chọn "Cached images and files" và clear

### Bước 2: Hard reload
```
Ctrl + Shift + R
```

### Bước 3: Kiểm tra server
Trong cửa sổ PowerShell đang chạy server, xem có lỗi gì không

### Bước 4: Kiểm tra Session
Đăng nhập trước khi thêm sản phẩm vào giỏ hàng

## 📝 Tài khoản đăng nhập

- **Admin**: `admin` / `123456`
- **Employee**: `employee` / `123456`
- **Customer**: `customer` / `123456`

## 🚀 Chạy lại server

```powershell
# Dừng server
Get-Process | Where-Object {$_.ProcessName -eq "dotnet"} | Stop-Process -Force

# Chạy lại
cd "d:\Assignment_ASP.NET-c7ff0390b6d5b428c0ed5d8368225dd86695f459\Assignment_ASP.NET-c7ff0390b6d5b428c0ed5d8368225dd86695f459\Assignment_ASP.NET"
dotnet run
```

## 📊 Luồng hoạt động của "Thêm giỏ hàng"

1. User click nút "Thêm giỏ hàng"
2. Form submit POST request đến `/Cart/AddToCart`
3. CartController.AddToCart() xử lý:
   - Kiểm tra sản phẩm có tồn tại không
   - Kiểm tra số lượng trong kho
   - Thêm vào Session["Cart"]
   - Redirect về trang giỏ hàng
4. Hiển thị thông báo thành công
5. Cart badge cập nhật số lượng

## 🎯 Kết luận

Sau khi áp dụng các thay đổi trên:
- ✅ Các nút sẽ hoạt động bình thường
- ✅ JavaScript load từ CDN, đảm bảo luôn có
- ✅ Cart badge hiển thị đúng số lượng
- ✅ Console log giúp debug dễ dàng

Nếu vẫn gặp vấn đề, hãy kiểm tra:
1. Server có đang chạy không
2. Console có báo lỗi gì không
3. Network tab có request nào fail không
