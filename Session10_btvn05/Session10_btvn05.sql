CREATE DATABASE SS10_btvn05;
USE SS10_btvn05;
-- Chi nhanh miên Bắc
CREATE TABLE Records_North (
Record_ID INT PRIMARY KEY,
Patient_Name VARCHAR(100),
Diagnosis TEXT,
Record_Date DATE

);
-- Chi nhánh miên Nam
CREATE TABLE Records_South (
Record_ID INT PRIMARY KEY,
Patient_Name VARCHAR(100),
Diagnosis TEXT,
Record_Date DATE
);
-- Chèn dữ liệu mâu (Gm cả trường hợp trùng ID đề kiêm thử)
INSERT INTO Records_North VALUES (1, 'Nguyen Van A', 'Flu', '2026-04-28' );
INSERT INTO Records_South VALUES (1, 'Le Thi B', 'Cold', '2026-04-28');

-- Xây dựng View tổng hợp: Tạo View tên National_Record_View bằng cách sử dụng lệnh UNION ALL.
-- Định danh chi nhánh: Trong View, tự động tạo thêm một cột ảo mang tên Branch_Name với giá trị 
-- tương ứng là 'North' hoặc 'South' cho mỗi bản ghi.
CREATE VIEW National_Record_View 
AS
SELECT 
    Record_ID,
    Patient_Name,
    Diagnosis,
    Record_Date,
	'North' AS Branch_Name
FROM Records_North
UNION ALL
SELECT 
    Record_ID,
    Patient_Name,
    Diagnosis,
    Record_Date,
	'South' AS Branch_Name
FROM Records_South;
/*
Xử lý xung đột: Kiểm tra trường hợp một bệnh nhân trùng mã ID ở cả hai chi nhánh. 
Phân tích cách View hiển thị dữ liệu này (Liệu có mất dữ liệu không?).
-Khi sử dụng UNION ALL, dữ liệu trùng Record_ID từ các chi nhánh vẫn được giữ nguyên, không bị mất.
-Tuy nhiên, điều này có thể gây trùng lặp logic, nên cần bổ sung thông tin phân biệt như Branch_Name để đảm bảo tính rõ ràng của dữ liệu.
*/

