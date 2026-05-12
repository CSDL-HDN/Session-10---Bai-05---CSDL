CREATE DATABASE SS10_BAI5_DB;
USE SS10_BAI5_DB;

-- Chi nhánh miền Bắc
CREATE TABLE Records_North (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);

-- Chi nhánh miền Nam
CREATE TABLE Records_South (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);

-- Chèn dữ liệu mẫu (Gồm cả trường hợp trùng ID để kiểm thử)
INSERT INTO Records_North VALUES (1, 'Nguyen Van A', 'Flu', '2026-04-28');
INSERT INTO Records_South VALUES (1, 'Le Thi B', 'Cold', '2026-04-28');


SELECT * FROM Records_North
UNION ALL -- dùng để hợp nhất 2 bảng dựa trên các dữ liệu trung mà không làm tăng dung lượng
SELECT * FROM Records_South;

-- tạo bảng view gộp dữ liệu cột 2 bảng nữa


-- CÁCH 1 SỬ DỤNG UNION SẼ GÂY MẤT DỮ LIỆU NẾU TRUNGF
CREATE  OR REPLACE VIEW National_Record_View 
AS 
SELECT * FROM Records_North 
UNION
SELECT * FROM Records_South;


-- CÁCH 2 SỬ DỤNG UNION ALL, SẼ KHÔNG MẤT DỮ LIỆU NẾU TRÙNG
CREATE  OR REPLACE VIEW National_Record_View_ALL  
AS 
SELECT * , 'North' AS  Branch_Name FROM Records_North 
UNION ALL
SELECT *, 'South' AS  Branch_Name FROM Records_South ;

-- Định danh chi nhánh: Trong View, tự động tạo thêm một cột ảo mang tên Branch_Name với giá trị tương ứng là 'North' hoặc 'South' cho mỗi bản ghi.

SELECT * FROM National_Record_View;
SELECT * FROM National_Record_View_ALL;