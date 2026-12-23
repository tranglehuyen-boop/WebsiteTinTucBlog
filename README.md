# WebsiteTinTucBlog
Website tin tức và blog có trang quản trị

## Form tìm kiếm - Trang bài viết (phụ trách: huonggiang-dev)

### Quy tắc validation
| Trường | Quy tắc |
|---|---|
| Từ khóa (q) | Bắt buộc; 2-100 ký tự; chỉ gồm chữ, số, khoảng trắng và - _ . , |
| Danh mục (danhmuc) | Có thể để trống; nếu có phải thuộc: Thời sự, Thế giới, Kinh doanh, Công nghệ, Giáo dục, Giải trí |

### Xử lý an toàn
- Chuẩn hóa: trim, gộp khoảng trắng thừa
- Kiểm tra phía server bằng PHP
- Hiển thị lỗi tại ô tương ứng, giữ lại dữ liệu đã nhập
- Mã hóa đầu ra bằng htmlspecialchars để chống XSS

### Route dự kiến
| Route | Phương thức | Chức năng |
|---|---|---|
| /tim-kiem.php?q=&danhmuc= | GET | Tìm kiếm bài viết |
| /chi-tiet-bai-viet.php?id= | GET | Xem chi tiết bài viết |