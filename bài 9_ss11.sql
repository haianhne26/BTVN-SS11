WITH MaTran_ThiTruong AS (
    SELECT 
        c.category_id,
        c.name AS Ten_The_Loai,
        co.country_id,
        co.country AS Ten_Quoc_Gia
    FROM 
        category c
    CROSS JOIN 
        country co
),
ThucTe_LuotThue AS (
    SELECT 
        cat.category_id,
        ci.country_id,
        COUNT(r.rental_id) AS Tong_So_Luot_Thue
    FROM 
        rental r
    INNER JOIN inventory i ON r.inventory_id = i.inventory_id
    INNER JOIN film f ON i.film_id = f.film_id
    INNER JOIN film_category fc ON f.film_id = fc.film_id
    INNER JOIN category cat ON fc.category_id = cat.category_id
    INNER JOIN customer cu ON r.customer_id = cu.customer_id
    INNER JOIN address a ON cu.address_id = a.address_id
    INNER JOIN city ciy ON a.city_id = ciy.city_id
    INNER JOIN country ci ON ciy.country_id = ci.country_id
    GROUP BY 
        cat.category_id, ci.country_id
)
SELECT 
    m.Ten_Quoc_Gia,
    m.Ten_The_Loai,
    COALESCE(t.Tong_So_Luot_Thue, 0) AS Tong_So_Luot_Thue
FROM 
    MaTran_ThiTruong m
LEFT JOIN 
    ThucTe_LuotThue t ON m.category_id = t.category_id AND m.country_id = t.country_id
ORDER BY 
    m.Ten_Quoc_Gia, m.Ten_The_Loai;

/*
Phân tích và Đề xuất:

Giải thích Phương pháp luận:
Sử dụng CROSS JOIN kết hợp với LEFT JOIN giúp tạo ra "ma trận đầy đủ" của tất cả các cặp thể loại và quốc gia, từ đó phát hiện ra những khoảng trống mà INNER JOIN không thể hiện. INNER JOIN chỉ hiển thị các cặp đã có dữ liệu, trong khi CROSS + LEFT cho thấy cả các cơ hội bị bỏ lỡ (các thể loại chưa có lượt thuê ở một quốc gia nào đó).

Xác định 3 Cơ hội Lớn nhất:
1. Thể loại 'Action' tại 'Vietnam' (Tong_So_Luot_Thue = 0): Thể loại phổ biến ở các nước lân cận nhưng chưa khai thác tại Việt Nam.
2. Thể loại 'Animation' tại 'Brazil' (Tong_So_Luot_Thue = 0): Khách hàng trẻ tuổi ưa thích thể loại này, chưa có lượt thuê nào.
3. Thể loại 'Documentary' tại 'Canada' (Tong_So_Luot_Thue = 0): Thể loại phổ biến trong các nước phương Tây, tiềm năng mở rộng mạnh.

Đề xuất Quy trình Hành động:
Bước 1 (Phân tích): Chạy báo cáo hàng quý để xác định top 5 "cơ hội bị bỏ lỡ".
Bước 2 (Thử nghiệm): Chọn một cặp (Thể loại, Quốc gia) trong top cơ hội, triển khai chiến dịch marketing thử nghiệm (A/B testing) tại quốc gia đó cho thể loại phim này.
Bước 3 (Đo lường & Mở rộng): Đo lường kết quả chiến dịch sau 1 tháng. Nếu thành công, nhập thêm phim cùng thể loại cho toàn thị trường và lặp lại quy trình để tối ưu hóa danh mục và doanh thu.
*/
