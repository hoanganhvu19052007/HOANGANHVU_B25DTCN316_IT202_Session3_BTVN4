-- 1. Cầu trúc bảng đơn hàng hiện tại
USE session3;
CREATE TABLE ORDERS (
OrderID INT PRIMARY KEY AUTO_INCREMENT,
CustomerName VARCHAR(100),
OrderDate DATETIME,
TotalAmount DECIMAL(18, 2),
Status VARCHAR(20), -- 'Completed', 'Canceled', 'Pending'
-- Giải pháp Soft Delete thường yêu cầu thêm cột này:
IsDeleted BIT DEFAULT 0
);
-- 2. Dữ liệu thực tế: Hôn hợp đơn hàng thành công và đơn hàng bị hủy
INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) VALUES
(N'Nguyên Văn A', '2023-01-10', 500000, 'Completed' ),
(N'Khách hang vang lai', '2023-02-15', 1200000, 'Canceled' ), -- "Rac" can xử lý
(N'Trần Thi B', '2023-05-20', 300000, 'Canceled' ),-- "Rác" cần xử lý
(N'Lê Văn C', '2024-01-05', 850000, 'Completed');
-- 3. Vần đề truy van chậm:
-- Mỗi khi tìm đơn hàng "Sống", hệ thong van phải quet qua đồng đơn "Hủy"
SELECT * FROM ORDERS WHERE Status = 'Completed';

-- Có 2 giải pháp

-- 1. Xóa khỏi bảng
DELETE FROM ORDERS 
WHERE Status = 'Canceled';

-- 2. Đánh giấu xóa 
UPDATE ORDERS
SET IsDeleted = 1
WHERE Status = 'Canceled';

-- Truy vấn
SELECT * FROM ORDERS 
WHERE Status = 'Completed'
AND IsDeleted = 0;

