/*
Cách 1: gom nhóm bằng GROUP BY toàn bộ dữ liệu sau đó lọc bằng having 
Cách 2: sử dụng WHERE để lọc các đơn bị HỦY/ LỖI, sau đó dùng GROUP BY 
để và having để lọc điều kiện theo yêu cầu
	Tiêu chí	|Cách 1				|Cách 2
    CPU			|Cao				|Thấp hơn
    RAM			|Cao				|Thấp hơn
	Dễ đọc code |Kém				|Dễ đọc hơn
*/

-- cách 1
SELECT hotel_id
FROM Bookings
GROUP BY hotel_id
HAVING 
    SUM(CASE WHEN status = 'COMPLETED' THEN 1 ELSE 0 END) >= 50
    AND AVG(CASE WHEN status = 'COMPLETED' THEN total_price END) > 3000000;
    
-- cách 2
SELECT hotel_id
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING 
    COUNT(*) >= 50
    AND AVG(total_price) > 3000000;