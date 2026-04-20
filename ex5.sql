create database BTVN_SS5;
use BTVN_SS5;

-- Trả lời bẫy dữ liệu:
/*
	- Để tạo ra một cột ảo (Xep_Hang) dựa trên logic điều kiện ngay trong lúc truy vấn,
    ta sử dụng cấu trúc CASE WHEN.
    - Giá trị NULL trong SQL đại diện cho sự "thiếu vắng dữ liệu". Nếu bạn không xử lý,
    các phép so sánh (> 500, <= 100) với NULL sẽ không trả về TRUE, khiến khách hàng mới
    bị bỏ sót hoặc gán nhãn sai.
    --> Cách xử lý: Sử dụng hàm COALESCE(total_orders, 0). Hàm này sẽ kiểm tra: 
    nếu total_orders là NULL, nó sẽ tự động chuyển thành 0 trước khi thực hiện so sánh, giúp logic rẽ nhánh hoạt động chính xác cho cả khách hàng mới.
*/

SELECT customer_name,
	CASE 
        WHEN COALESCE(total_orders, 0) > 500 THEN 'Kim Cương'
        WHEN COALESCE(total_orders, 0) >= 100 THEN 'Vàng'
        ELSE 'Bạc'
    END AS Xep_Hang
FROM Users;