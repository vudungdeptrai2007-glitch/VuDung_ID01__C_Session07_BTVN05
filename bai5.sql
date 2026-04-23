-- Nếu dùng AVG() bình thường + GROUP BY
--  sẽ bị gộp thành 1 dòng => mất từng khóa học
-- Giải pháp: dùng Scalar Subquery (truy vấn con trả về 1 giá trị)
-- Query con: SELECT AVG(price) FROM Courses
--  trả về 1 số (giá trung bình toàn bộ khóa học)
-- Query này được đặt trong SELECT
--  mỗi dòng (mỗi khóa học) đều lấy được giá trung bình đó
--  ta vừa có:
-- + dữ liệu chi tiết (title, price)
-- + dữ liệu tổng quan (avg toàn hệ thống)

SELECT 
    title,
    price,
    price - (SELECT AVG(price) FROM Courses) AS Price_Difference
FROM Courses;