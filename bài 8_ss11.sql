SELECT 
    c1.first_name || ' ' || c1.last_name AS Ten_Khach_Hang_1,
    c2.first_name || ' ' || c2.last_name AS Ten_Khach_Hang_2,
    c1.email AS Email_Khach_Hang_1,
    ci.city AS Ten_Thanh_Pho
FROM 
    customer c1
INNER JOIN 
    customer c2 ON c1.address_id = c2.address_id AND c1.customer_id < c2.customer_id
INNER JOIN 
    address a1 ON c1.address_id = a1.address_id
INNER JOIN 
    city ci ON a1.city_id = ci.city_id;

-- Lưu ý: c1.customer_id < c2.customer_id giúp loại bỏ cặp trùng và loại bỏ cặp một khách hàng với chính mình

/*
Phân tích và Lập luận:

Hiệu quả của Chiến dịch:
Dựa trên số lượng cặp khách hàng sống cùng thành phố, chiến dịch "Cùng xem phim, thêm bạn hiền" có tiềm năng tốt. Nhiều cặp khách hàng gần nhau cho thấy cơ hội tạo ra mạng lưới giới thiệu tự nhiên và tăng lượng khách thuê phim.

Rủi ro và Cân nhắc:
Việc gửi email marketing nhắm đến "người hàng xóm" có thể gây lo ngại về quyền riêng tư nếu khách hàng nhận thấy dữ liệu cá nhân được sử dụng quá trực tiếp. Để cân bằng, thông điệp nên mang tính khuyến khích chung, không tiết lộ thông tin cụ thể của hàng xóm, hoặc sử dụng dữ liệu ẩn danh.

Cải tiến phương pháp:
Thay vì chỉ dựa vào thành phố, có thể thêm các điều kiện sau để tăng khả năng hai người thực sự quen biết nhau:
1. Cùng thuê ít nhất một bộ phim giống nhau trong lịch sử.
2. Có cùng thể loại phim yêu thích dựa trên lịch sử thuê.
3. Sống trong cùng quận/phường để gần hơn, không chỉ cùng thành phố.
4. Thời gian đăng ký dịch vụ gần nhau, tăng khả năng tương tác.
Các điều kiện này giúp giảm rủi ro gửi marketing không hiệu quả và nhắm đúng khách hàng tiềm năng.
*/
