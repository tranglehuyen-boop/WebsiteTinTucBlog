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

## Cập nhật Bài tập về nhà 3 - Form liên hệ an toàn

### 1. Form đã tích hợp & Quy tắc validation
- File xử lý: `secure_contact.php`
- Kiểm tra bắt buộc nhập với các trường quan trọng.
- Kiểm tra đúng định dạng, độ dài hợp lệ.
- Hiển thị lỗi ngay tại trường tương ứng khi dữ liệu không hợp lệ.
- Giữ lại dữ liệu hợp lệ người dùng đã nhập khi form có lỗi.
- Chuẩn hóa dữ liệu đầu vào và mã hóa trước khi hiển thị để tránh XSS.

### 2. Danh sách route dự kiến
- `/index.php`: Trang chủ
- `/about.php`: Giới thiệu
- `/chi-tiet-bai-viet.php`: Xem chi tiết bài viết
- `/tim-kiem.php`: Tìm kiếm bài viết
- `/secure_contact.php`: Form liên hệ an toàn
- `/quản trị viên/logout.php`: Đăng xuất quản trị

### 3. Phân công thành viên
- `phunghagiang9999-commits`: Tích hợp form liên hệ an toàn (`secure_contact.php`), xây dựng giao diện Quản Trị Nội Dung `form3-quan-tri.html`, cập nhật `README.md`.
- `tranglehuyen-boop`: Xây dựng giao diện Trang chủ (`index.php`), cập nhật thanh menu liên kết (`includes/header.php`), và hoàn thiện form liên hệ an toàn (`contact.php`, `includes/validation.php`: kiểm tra server-side, giữ dữ liệu khi lỗi, chống XSS).
- `Huonggiang-dev`: Xây dựng giao diện Trang bài viết (tim-kiem.php, chi-tiet-bai-viet.php), thiết kế chức năng tìm kiếm bài viết theo từ khóa, lọc theo danh mục và hiển thị nội dung chi tiết bài viết.
- `thuyanguyen0507-png`: Xây dựng Dashboard('Dashbroad.php'), tạo phần đăng nhập admin ('login.php');('auth.php')
#### Form 1 - Trang chủ
<img width="1900" height="979" alt="1" src="https://github.com/user-attachments/assets/9ad1f72e-e572-4e25-8f86-382966abcfd4" />
<img width="1894" height="939" alt="2" src="https://github.com/user-attachments/assets/47572ca3-4f6b-4a6b-9659-136003f45d19" />

#### Form 2 - Trang bài viết
<img width="1848" height="934" alt="2" src="https://github.com/user-attachments/assets/ebac0729-b686-4ae2-b23a-6e656adc9645" />
<img width="1837" height="943" alt="1" src="https://github.com/user-attachments/assets/1cc308b0-8d6e-43b0-87ee-ec8de05654b2" />

#### Form 3 - Quản trị nội dung
<img width="1877" height="541" alt="1" src="https://github.com/user-attachments/assets/3a6c6e4f-8d03-411e-935c-6c7e4f7eb0b3" />
<img width="1536" height="592" alt="2" src="https://github.com/user-attachments/assets/8562581a-9db2-4c72-a583-8a9ffc630c04" />
<img width="1893" height="838" alt="3" src="https://github.com/user-attachments/assets/76336535-c557-404d-bf73-140122d556c4" />

#### Form 4 - Quản trị hệ thống
<img width="1917" height="1130" alt="1" src="https://github.com/user-attachments/assets/0a01160e-163e-4ec2-9df7-332903555134" />
<img width="1917" height="1132" alt="2" src="https://github.com/user-attachments/assets/7ba88e70-6ba8-49a7-ac45-5e406248ff91" />
<img width="1912" height="1127" alt="3" src="https://github.com/user-attachments/assets/e587a0f0-cbb5-4896-acce-4740bc69bbf4" />
