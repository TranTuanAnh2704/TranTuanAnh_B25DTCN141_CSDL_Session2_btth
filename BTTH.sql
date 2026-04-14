CREATE TABLE BOOK (
    MaSach CHAR(5) PRIMARY KEY,                      -- Chuỗi cố định 5 ký tự, Khóa chính
    TenSach VARCHAR(200) NOT NULL,                   -- Độ dài linh hoạt tối đa 200, Không để trống
    SoLuong INT,
    GiaThue DECIMAL(10,2) DEFAULT 5000,              -- Kiểu thập phân chính xác, mặc định 5000
    
    CONSTRAINT CHK_SoLuong CHECK (SoLuong >= 0)      -- Số lượng không được âm
);

-- ---------------------------------------------------------
-- Thao tác 2: Hiệu chỉnh cấu trúc bảng (Cơi nới)
-- Thêm cột NgayNhap dùng kiểu DATE
-- ---------------------------------------------------------
ALTER TABLE BOOK 
ADD NgayNhap DATE;

-- ---------------------------------------------------------
-- Thao tác 3: Thiết lập mối quan hệ (Khóa ngoại)
-- ---------------------------------------------------------
CREATE TABLE BORROW_BOOKS (
    MaMuon INT AUTO_INCREMENT PRIMARY KEY,           -- Số nguyên tự tăng, Khóa chính
    MaSach CHAR(5),                                  -- Cùng kiểu dữ liệu mỏ neo CHAR(5) với bảng BOOK
    NgayMuon DATETIME DEFAULT CURRENT_TIMESTAMP,     -- Mặc định hệ thống giờ ngày hiện tại
    
    CONSTRAINT FK_BorrowBooks_Book FOREIGN KEY (MaSach) REFERENCES BOOK(MaSach) -- Xác định khóa ngoại
);