USE website_tin_tuc_blog;

INSERT INTO users (full_name, email, password_hash, role, is_active) VALUES
('Quản trị viên NEWS', 'admin@news.vn', '$2y$10$examplehashadmin000000000000000000000000000000000000', 'admin', 1),
('Biên tập viên 01', 'editor@news.vn', '$2y$10$examplehasheditor00000000000000000000000000000000000', 'editor', 1),
('Độc giả mẫu', 'user@news.vn', '$2y$10$examplehashuser000000000000000000000000000000000000', 'user', 0)
ON DUPLICATE KEY UPDATE full_name = VALUES(full_name);

INSERT INTO categories (name, slug) VALUES
('Thời sự', 'thoi-su'),
('Công nghệ', 'cong-nghe'),
('Giáo dục', 'giao-duc'),
('Đời sống', 'doi-song')
ON DUPLICATE KEY UPDATE name = VALUES(name);

INSERT INTO posts (title, slug, summary, content, status, author_id, category_id) VALUES
('Những xu hướng công nghệ nổi bật năm 2026', 'xu-huong-cong-nghe-2026', 'Tổng hợp thay đổi đáng chú ý.', 'Nội dung chi tiết tiếng Việt.', 'published', 1, 2),
('Phương pháp học tập hiệu quả cho sinh viên', 'phuong-phap-hoc-tap-sinh-vien', 'Ghi chú ôn thi.', 'Nội dung chi tiết tiếng Việt.', 'published', 2, 3),
('Thói quen cân bằng nhịp sống', 'thoi-quen-can-bang-nhip-song', 'Bản nháp chờ duyệt.', 'Nội dung bản nháp tiếng Việt.', 'draft', 1, 4)
ON DUPLICATE KEY UPDATE title = VALUES(title);

INSERT INTO comments (post_id, author_name, body) VALUES
(1, 'Minh Anh', 'Bài viết dễ hiểu, bám sát thực tế.');