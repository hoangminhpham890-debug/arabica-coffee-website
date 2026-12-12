# Arabica Coffee — WordPress + WooCommerce

Mã nguồn và dữ liệu mẫu của web bán cà phê **Arabica Coffee** (bản gốc: istg.click).
Toàn bộ thông tin cá nhân và khóa bí mật đã được loại bỏ — xem [SANITIZE_REPORT.md](SANITIZE_REPORT.md).

## Bên trong repo

| Thư mục / file | Nội dung |
|---|---|
| `wp-content/` | Giao diện (Flatsome + child theme `shost-theme`), plugin, ảnh |
| `database/database.sql` | Database đã làm sạch (sản phẩm, trang, menu, cài đặt) |
| `docker-compose.yml` | Chạy thử nhanh bằng Docker |
| `wp-config-sample.php` | Mẫu cấu hình khi cài lên hosting |

Không có WordPress core (`wp-admin`, `wp-includes`) — tải bản gốc từ wordpress.org.

## Đăng nhập sau khi cài

- Trang quản trị: `/wp-admin`
- Tài khoản: `admin`
- Mật khẩu tạm: `ChangeMe-123`

**Đổi mật khẩu và email ngay sau lần đăng nhập đầu** (Người dùng → Hồ sơ).

---

## Cách 1 — Chạy thử trên máy bằng Docker (dễ nhất)

Cần cài [Docker Desktop](https://www.docker.com/products/docker-desktop/).

```bash
git clone https://github.com/<ten-ban>/istg-wordpress.git
cd istg-wordpress
docker compose up -d
```

Đợi khoảng 1 phút rồi mở <http://localhost:8080>. Database được import tự động ở lần chạy đầu.

Dừng: `docker compose down` · Xóa sạch để làm lại: `docker compose down -v`

## Cách 2 — Cài lên hosting thật

1. **Tải WordPress gốc** tại <https://wordpress.org/download/> và giải nén lên hosting (thư mục `public_html`).
2. **Chép thư mục `wp-content`** trong repo này đè lên `wp-content` trên hosting.
3. **Tạo database** mới trong trang quản trị hosting (MySQL/MariaDB), ghi lại tên DB, user, mật khẩu.
4. **Import** `database/database.sql` vào database vừa tạo (phpMyAdmin → Nhập).
5. **Tạo `wp-config.php`**: đổi tên `wp-config-sample.php`, điền thông tin database và tạo khóa bảo mật mới tại <https://api.wordpress.org/secret-key/1.1/salt/>.
6. **Đổi địa chỉ web** từ `http://localhost:8080` sang tên miền của bạn — dùng một trong hai cách:
   - WP-CLI:
     ```bash
     wp search-replace 'http://localhost:8080' 'https://ten-mien-cua-ban.com' --all-tables
     wp search-replace '/var/www/html' "$(pwd)" --all-tables
     ```
   - Hoặc tạm sửa `siteurl` và `home` trong bảng `wp_options` thành tên miền mới, đăng nhập, rồi cài plugin **Better Search Replace** để thay phần còn lại.
   > Không dùng "Find & Replace" thô trong file SQL — sẽ làm hỏng dữ liệu serialize của WordPress.
7. Vào **Cài đặt → Đường dẫn tĩnh** → bấm **Lưu** để làm mới link.

## Việc cần cấu hình lại sau khi cài

- **Gửi email (SMTP):** cấu hình lại trong plugin SMTP bằng tài khoản email của bạn.
- **Thanh toán:** điền thông tin tài khoản ngân hàng / PayPal trong WooCommerce → Cài đặt → Thanh toán.
- **Email người nhận form liên hệ:** Liên hệ (Contact Form 7) → sửa mục "Mail".
- **Bản quyền giao diện Flatsome:** đây là theme trả phí; mỗi web cần license riêng để nhận cập nhật.
- **Hiển thị trên Google:** repo đang để chế độ ẩn khỏi công cụ tìm kiếm. Bật lại ở Cài đặt → Đọc khi web chạy thật.
