-- Phân tích nguyên nhân lỗi:
-- AND được ưu tiên cao hơn OR
-- Quận 1: không bị ràng buộc bởi điều kiện rating > 4.0 → lấy tất cả nhà hàng, kể cả rating thấp (2.0–3.0)
-- Quận 3: được lọc đúng (phải > 4.0)
-- thực thi:
SELECT restaurant_name, address, rating FROM Restaurants
WHERE (district = 'Quận 1' OR district = 'Quận 3') AND rating > 4.0;