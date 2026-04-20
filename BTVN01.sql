CREATE DATABASE  session05_sql;
USE session05_sql;

CREATE TABLE Restaurants (
    id INT PRIMARY KEY,
    restaurant_name VARCHAR(100),
    district VARCHAR(50),
    address VARCHAR(255),
    rating DECIMAL(2, 1)
);

-- LỖI : SQL sẽ chạy cụm (district = 'Quận 3' AND rating > 4.0) trước.
-- Kết quả: Lấy TOÀN BỘ Quận 1 (bất kể rating) + Quận 3 (rating > 4).
-- Cách khắc phục: Dấu ngoặc giúp SQL hiểu rằng điều kiện Rating phải áp dụng cho CẢ Quận 1 và Quận 3.
SELECT restaurant_name, address, rating
FROM Restaurants
WHERE (district = 'Quận 1' OR district = 'Quận 3') 
AND rating > 4.0;                               	

