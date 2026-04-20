/*
1. Giải pháp kiến trúc: 
Để chủ động rẽ nhánh logic và tạo cột ảo ngay trong quá trình SELECT, chúng ta sử dụng cấu trúc CASE WHEN ... THEN ... ELSE ... END

2. Xử lý ngoại lệ:
Luồng xử lý: Chúng ta sẽ đưa điều kiện kiểm tra NULL lên vị trí ưu tiên cao nhất trong khối CASE WHEN để ép giá trị NULL về 0
trước khi so sánh. Trong bài này, việc tách riêng nhánh IS NULL sẽ giúp báo cáo rõ ràng hơn.
*/

-- 3. Code hoàn chỉnh:
SELECT user_name AS "Tên_Khách_Hàng",
    CASE 
        WHEN total_orders IS NULL THEN 'Mới đăng ký'
        WHEN total_orders > 500 THEN 'Kim Cương'
        WHEN total_orders BETWEEN 100 AND 500 THEN 'Vàng'
        ELSE 'Bạc'
    END AS "Xep_Hang"
FROM Users;