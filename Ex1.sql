-- 1.	
-- Thất thoát tài chính: Mặc dù DECIMAL đã được sử dụng ở đây, hãy đảm bảo tất cả các bảng liên quan (như Orders) cũng phải dùng DECIMAL. Tuyệt đối tránh FLOAT để ngăn chặn lỗi làm tròn.
-- Lãng phí bộ nhớ: Việc giảm VARCHAR(255) xuống VARCHAR(100) và DECIMAL(18,2) xuống DECIMAL(10,2) giúp tiết kiệm đáng kể không gian lưu trữ và tăng tốc độ đánh chỉ mục cho hàng triệu bản ghi.
-- 2.	Viết lại câu lệnh 
CREATE TABLE PRODUCTS (
    ID INT UNSIGNED AUTO_INCREMENT PRIMARY KEY, 
    ProductName VARCHAR(100) NOT NULL, 
    Price DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    Description TEXT
);
