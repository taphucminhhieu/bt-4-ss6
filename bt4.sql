-- chọn cách 2 bởi Lọc sớm bằng WHERE giúp giảm dữ liệu trước khi GROUP BY, từ đó tối ưu hiệu năng (CPU, RAM) tốt hơn so với lọc trễ bằng HAVING 
-- còn cách 1 : tốn nhiều CPU và RAM vì phải xử lý toàn bộ dữ liệu (kể cả đơn không cần thiết) rồi mới lọc, trong khi Cách 2 dùng WHERE để loại bỏ dữ liệu dư thừa ngay từ đầu nên tối ưu và nhanh hơn. 

create database bt4;
use bt4;

SELECT hotel_id
FROM Orders
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING 
    COUNT(*) >= 50
    AND AVG(total_price) > 3000000;