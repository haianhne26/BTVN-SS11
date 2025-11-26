-- Nhiệm vụ 1: Xác định 5 Thể loại Phim Phổ biến nhất
SELECT 
    c.name AS Ten_The_Loai,
    COUNT(r.rental_id) AS So_Luot_Thue
FROM 
    category c
INNER JOIN 
    film_category fc ON c.category_id = fc.category_id
INNER JOIN 
    film f ON fc.film_id = f.film_id
INNER JOIN 
    inventory i ON f.film_id = i.film_id
INNER JOIN 
    rental r ON i.inventory_id = r.inventory_id
GROUP BY 
    c.name
ORDER BY 
    So_Luot_Thue DESC
LIMIT 5;

-- Nhiệm vụ 2: Lập danh sách các Phim "Tồn Kho Chết"
SELECT 
    f.title AS Ten_Phim_Chua_Nhap
FROM 
    film f
LEFT JOIN 
    inventory i ON f.film_id = i.film_id
WHERE 
    i.inventory_id IS NULL;

/*
Nhiệm vụ 3: Phân tích và Đề xuất

Nhận định về Danh mục:
Dựa trên kết quả Nhiệm vụ 1, chiến lược nhập hàng nên tập trung vào những thể loại có số lượt thuê cao nhất, vì đây là những thể loại thu hút khách hàng và mang lại doanh thu. Tăng cường nhập thêm phim thuộc các thể loại này sẽ tối ưu hóa lợi nhuận và giảm rủi ro tồn kho.

Hành động với "Tồn Kho Chết":
Danh sách Nhiệm vụ 2 cho thấy các phim chưa từng được nhập kho. Đối với những phim này, công ty nên xem xét loại bỏ hoặc tạm dừng việc duy trì trong danh mục sản phẩm, để giảm chi phí lưu kho và tập trung vào những phim thực sự tạo ra doanh thu. Tuy nhiên, cần kiểm tra lại với các chi nhánh để đảm bảo không có nhu cầu đặc biệt nào.

Mở rộng Vấn đề:
Một phim chưa từng được nhập kho có thể do nguyên nhân khác ngoài việc không hấp dẫn, ví dụ:
1. Phim mới được thêm vào danh mục nhưng chưa kịp nhập kho.
2. Hạn chế về số lượng bản sao, hoặc vấn đề cung ứng từ nhà cung cấp.
3. Phim thuộc danh mục niche (ít phổ biến) nhưng vẫn cần có trong danh mục để hoàn thiện bộ sưu tập.
*/
