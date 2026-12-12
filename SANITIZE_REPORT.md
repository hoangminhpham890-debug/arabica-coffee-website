# Báo cáo làm sạch dữ liệu

Nguồn: bản xuất phpMyAdmin của database `gryrblwkhosting_istgclick` (11/12/2026).
Mọi thay thế đều xử lý đúng định dạng serialize của WordPress, sau đó import thử lại vào một database trống để kiểm tra: không có dòng serialize nào bị hỏng.

## Đã xóa hẳn

| Dữ liệu | Vị trí |
|---|---|
| Mật khẩu ứng dụng Gmail dùng gửi SMTP + 2 địa chỉ Gmail | `wp_options`: `wp_smtp_options`, `solid_smtp_providers` |
| Mã mua bản quyền theme Flatsome | `wp_options`: `flatsome_registration` |
| Khóa plugin All-in-One WP Migration, khóa chia sẻ WooCommerce | `wp_options` |
| 8 khóa/salt bảo mật WordPress (WordPress tự tạo lại) | `wp_options` |
| Phiên đăng nhập, IP vị trí, giỏ hàng lưu, mã theo dõi của admin | `wp_usermeta` |
| 2 bình luận (có email + IP) | `wp_comments`, `wp_commentmeta` |
| Thống kê truy cập (44 khách, có IP) | `wp_statistics_*` |
| Nhật ký gửi mail (12 thư) | `wp_wpsmtp_logs` |
| Gói sao lưu Duplicator | `wp_duplicator_packages` |
| Nhật ký tác vụ nền (2.393 dòng) | `wp_actionscheduler_logs` |
| 152 bản sửa đổi cũ của trang/bài | `wp_posts` (revision) |
| Cache tạm (transient) | `wp_options` |
| Phiên, API key, token thanh toán, webhook, nhật ký WooCommerce | các bảng `wp_woocommerce_*`, `wp_wc_*` (đều trống hoặc đã xóa) |

## Đã thay thế

| Trước | Sau |
|---|---|
| Tài khoản admin (email Gmail cá nhân, mật khẩu thật) | `admin` / `admin@example.com` / mật khẩu tạm `ChangeMe-123` |
| Email cá nhân + email cũ `info@shostweb.com` ở các cài đặt WooCommerce, PayPal, form liên hệ | `admin@example.com` |
| `https://istg.click` và tên miền demo cũ `coffeeshop(1).shostweb.com` | `http://localhost:8080` |
| Đường dẫn máy chủ `/home/gryrblwkhosting/public_html` (lộ tên tài khoản hosting) | `/var/www/html` |

## Giữ nguyên (nội dung công khai của trang)

- Sản phẩm (7), trang (9), menu, ảnh đính kèm (53), cài đặt giao diện, SEO, tiền tệ.
- Thông tin liên hệ hiển thị trên trang (đang là dữ liệu mẫu: `info@domain.com`, hotline 1900…).
- Đơn hàng / khách hàng: database gốc **không có** đơn hàng hay khách hàng nào.

## Việc chủ web nên làm (trên web thật istg.click)

1. **Thu hồi mật khẩu ứng dụng Gmail** của tài khoản dùng cho SMTP (Google Account → Bảo mật → Mật khẩu ứng dụng). Mật khẩu này đang lưu dạng chữ thường trong database gốc.
2. Đổi mật khẩu admin WordPress.
3. Không đưa file `.sql` gốc (chưa làm sạch) lên bất kỳ đâu.
