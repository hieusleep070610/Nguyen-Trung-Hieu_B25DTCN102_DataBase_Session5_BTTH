CREATE DATABASE order_db;
USE order_db;

CREATE TABLE orders(
    order_id INT PRIMARY KEY,
    total_amount INT,
    note TEXT,
    user_id INT,
    status VARCHAR(20)
);

INSERT INTO orders VALUES
(1, 2500000, 'giao gấp trong ngày', 101, 'COMPLETED'),
(2, 4500000, 'khách VIP cần gấp', 102, 'CANCELLED'),
(3, 10000000, 'đơn lớn bất thường', 103, 'COMPLETED'), 
(4, 3000000, 'bình thường', NULL, 'COMPLETED'),
(5, 3500000, 'gấp xử lý ngay', 104, 'CANCELLED');

SELECT order_id,total_amount,note,user_id,status,
CASE 
	WHEN total_amount > 4000000 THEN 'Nguy hiểm'
	else 'Bình thường'
END as Alert_Level
FROM orders
WHERE total_amount BETWEEN 2000000 AND 5000000 AND status != 'CANCELLED'AND (note LIKE '%gấp%' OR user_id IS NULL)
ORDER BY total_amount DESC
LIMIT 20 OFFSET 40;
-- toán tử OR cho yêu cầu số 3 lại dễ làm hỏng toàn bộ điều kiện lọc của yêu cầu 1 và 2 vì khi kết hợp với toán tử AND
-- AND có tính ưu tiên cao hơn dẫn tới việc lọc dữ liệu vẫn để lọt dữ liệu không thoả mãn
-- Giải pháp là sử dụng () 

-- Công thức OFFSET
-- OFFSET = ( trang hiện tại - 1) * số dòng trong 1 trang