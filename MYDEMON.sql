DROP DATABASE IF EXISTS `MyDemon:D`;
CREATE DATABASE `MyDemon:D`;
USE `MyDemon:D`;
SET SQL_SAFE_UPDATES = 0;
CREATE TABLE `Customers` (
	`Costomer_Id` VARCHAR(10) PRIMARY KEY,
    `Full_Name` VARCHAR(100) NOT NULL,
    `License_No` VARCHAR(20) NOT NULL UNIQUE,
    `Phone` VARCHAR(15) NOT NULL,
    `Address` VARCHAR(200)
);

CREATE TABLE `Staffs`(
	`Staff_Id` VARCHAR(10) PRIMARY KEY,
    `Full_Name` VARCHAR(100) NOT NULL,
    `Branch` VARCHAR(50) NOT NULL,
    `Salary_Base` DECIMAL(15, 2) CHECK(`Salary_Base` >=0),
    `Perfỏrmance_Score` DECIMAL(3,2) DEFAULT 0
);

CREATE TABLE `Rentals`(
	`Rental_Id` INT PRIMARY KEY AUTO_INCREMENT,
    `Customer_Id` VARCHAR(10),
    `Staff_Id` VARCHAR(10),
    `Rental_Date` TIMESTAMP NOT NULL,
    `Return_Date` TIMESTAMP NOT NULL,
    `Status` ENUM('Booked', 'PickedUp', 'Returned', 'Cancelled'),
    CONSTRAINT `fk_Staff_Rental`
    FOREIGN KEY (`Staff_Id`) REFERENCES `Staffs` (`Staff_Id`),
    CONSTRAINT `fk_Custom_Rental`
    FOREIGN KEY (`Customer_Id`) REFERENCES `Customers`(`Costomer_Id`)
);

CREATE TABLE `Payments`(
	`Payment_Id` INT PRIMARY KEY AUTO_INCREMENT,
    `Rental_Id` INT,
    `Payment_Method` VARCHAR(50) NOT NULL,
    `Payment_Date` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `Amount` DECIMAL(15,2) CHECK(`Amount` >= 0)
);

-- Chèn dữ liệu
-- Customers
INSERT INTO `Customers` (`Costomer_Id`, `Full_Name`, `License_No`, `Phone`, `Address`) 
VALUES
('C001', 'Nguyễn Văn A', 'DL12345', '0901000001', 'Hà Nội'),
('C002', 'Trần Thị B', 'DL12346', '0901000002', 'Hải Phòng'),
('C003', 'Lê Văn C', 'DL12347', '0901000003', 'Đà Nẵng'),
('C004', 'Phạm Thị D', 'DL12348', '0901000004', 'Huế'),
('C005', 'Hoàng Văn E', 'DL12349', '0901000005', 'TP.HCM'),
('C006', 'Nguyễn Thị F', 'DL12350', '0901000006', 'Cần Thơ'),
('C007', 'Trần Văn G', 'DL12351', '0901000007', 'Nha Trang'),
('C008', 'Lê Thị H', 'DL12352', '0901000008', 'Quảng Ninh'),
('C009', 'Phạm Văn I', 'DL12353', '0901000009', 'Bắc Ninh'),
('C010', 'Hoàng Thị K', 'DL12354', '0901000010', 'Hà Nam');


-- Staffs
INSERT INTO `Staffs` (`Staff_Id`, `Full_Name`, `Branch`, `Salary_Base`, `Perfỏrmance_Score`) VALUES
('S001', 'Nguyễn Minh', 'Hà Nội', 10000000, 0.8),
('S002', 'Trần Anh', 'Hải Phòng', 9500000, 0.7),
('S003', 'Lê Bình', 'Đà Nẵng', 9000000, 0.9),
('S004', 'Phạm Cường', 'Huế', 9200000, 0.6),
('S005', 'Hoàng Dũng', 'TP.HCM', 11000000, 0.85),
('S006', 'Nguyễn Hải', 'Cần Thơ', 8700000, 0.75),
('S007', 'Trần Khánh', 'Nha Trang', 8800000, 0.65),
('S008', 'Lê Long', 'Quảng Ninh', 9100000, 0.8),
('S009', 'Phạm Nam', 'Bắc Ninh', 9300000, 0.7),
('S010', 'Hoàng Phúc', 'Hà Nam', 8900000, 0.6);

-- Rentals
INSERT INTO `Rentals` (`Customer_Id`, `Staff_Id`, `Rental_Date`, `Return_Date`, `Status`) VALUES
('C001', 'S001', '2026-04-01 08:00:00', '2026-04-03 08:00:00', 'Returned'),
('C002', 'S002', '2026-04-02 09:00:00', '2026-04-05 09:00:00', 'Returned'),
('C003', 'S003', '2026-04-03 10:00:00', '2026-04-06 10:00:00', 'PickedUp'),
('C004', 'S004', '2026-04-04 11:00:00', '2026-04-07 11:00:00', 'Booked'),
('C005', 'S005', '2026-04-05 12:00:00', '2026-04-08 12:00:00', 'Cancelled'),
('C006', 'S006', '2026-04-06 08:30:00', '2026-04-09 08:30:00', 'Returned'),
('C007', 'S007', '2026-04-07 09:30:00', '2026-04-10 09:30:00', 'PickedUp'),
('C008', 'S008', '2026-04-08 10:30:00', '2026-04-11 10:30:00', 'Returned'),
('C009', 'S009', '2026-04-09 11:30:00', '2026-04-12 11:30:00', 'Booked'),
('C010', 'S010', '2026-04-10 12:30:00', '2026-04-13 12:30:00', 'Returned');

-- Payments (chỉ thanh toán cho các đơn không bị Cancel)
INSERT INTO `Payments` (`Rental_Id`, `Payment_Method`, `Payment_Date`, `Amount`) VALUES
(1, 'Cash', '2026-04-03 09:00:00', 500000),
(2, 'Card', '2026-04-05 10:00:00', 700000),
(3, 'Transfer', '2026-04-04 11:00:00', 650000),
(4, 'Cash', '2026-04-04 12:00:00', 400000),
(6, 'Card', '2026-04-09 09:00:00', 800000),
(7, 'Transfer', '2026-04-08 10:00:00', 600000),
(8, 'Cash', '2026-04-11 11:00:00', 750000),
(9, 'Card', '2026-04-09 12:00:00', 550000),
(10, 'Transfer', '2026-04-13 13:00:00', 900000),
(1, 'Transfer', '2026-04-03 10:00:00', 200000);

-- cập nhập
UPDATE `customers`
SET `Address` ='Lien Chieu, Da Nang'
WHERE `Costomer_Id` = 'C003';

UPDATE `staffs`
SET `Salary_Base` = `Salary_Base` * 1.1 , `Perfỏrmance_Score` = 4.8
WHERE `Staff_Id` = 'S002';

DELETE FROM `rentals`
WHERE `Status` = 'Cancelled' AND `Rental_Date` < '2024-01-01';

ALTER TABLE `customers`
MODIFY `Address` VARCHAR(200) DEFAULT 'UNKNOWM';

ALTER TABLE `staffs`
ADD COLUMN `Email` VARCHAR(100) NOT NULL;

UPDATE `payments`
SET `Amount` = `Amount`*0.95
WHERE `Payment_Method` = 'Cash';

ALTER TABLE `rentals`
ADD CONSTRAINT `Check_Return_Date` CHECK(`Return_Date` >= `Rental_Date`);

-- PHẦN II
SELECT `Full_Name`, `Perfỏrmance_Score`
FROM `staffs`
WHERE `Perfỏrmance_Score` >= 4.0 AND `Branch` = 'Hà Nội';

SELECT * FROM `customers`
WHERE `Full_Name` LIKE '%Hoàng%' AND `Phone` IS NOT NULL;

-- 2. Hiển thị danh sách hợp đồng: rental_id, rental_date, status, sắp xếp theo rental_date mới nhất lên đầu.
SELECT `Rental_Id`, `Rental_Date`, `Status`
FROM `rentals`
ORDER BY `Rental_Date` DESC;


-- Lấy 3 bản ghi thanh toán mới nhất có phương thức là 'Credit Card'
SELECT * FROM `payments`
WHERE `Payment_Method` = 'Credit Card'
ORDER BY `Payment_Date` DESC
LIMIT 3;


-- 4. Hiển thị staff_id, full_name của nhân viên, bỏ qua 3 người đầu tiên và lấy 2 người tiếp theo.
SELECT `Staff_Id`, `Full_Name` FROM `staffs`
LIMIT 2 OFFSET 3;


-- Lọc theo khoảng (Between): Liệt kê các phiếu thanh toán có số tiền (amount) nằm trong khoảng từ 1.000.000 đến 5.000.000
SELECT * FROM `payments`
WHERE `Amount` BETWEEN 1000000 AND 5000000;

-- Xử lý thời gian: Hiển thị danh sách các hợp đồng thuê xe (Rentals) được thực hiện trong tháng 10 năm 2024
SELECT * FROM `rentals`
WHERE (`Rental_Date` BETWEEN '2024-10-01' AND '2024-10-31')
AND  (`Return_Date` BETWEEN '2024-10-01' AND '2024-10-31');

-- 7. Tìm giá trị duy nhất (Distinct): Lấy danh sách các thành phố (chi nhánh) khác nhau từ bảng Staffs mà không trùng lặp.
SELECT DISTINCT `Branch` FROM `staffs`;

-- 8. Lọc theo danh sách (In): Tìm các nhân viên làm việc tại chi nhánh "Hanoi" hoặc "Da Nang".

SELECT * FROM `staffs`
WHERE `Branch` IN ('Hà Nội', 'Đà Nẵng');

-- 9. Kiểm tra giá trị trống (Is Null): Liệt kê những khách hàng chưa cập nhật số bằng lái xe (license_no là NULL) - Lưu ý: Sinh viên cần chỉnh sửa lại ràng buộc NOT NULL lúc tạo bảng để làm câu này.
ALTER TABLE `customers`
MODIFY `License_No` VARCHAR(20) UNIQUE;

UPDATE `customers`
SET `License_No` = NULL
WHERE `Costomer_Id` IN ('C001', 'C003');

SELECT * FROM `customers`
WHERE `License_No` IS NULL;

-- TRUY VẪN NÂNG CAO

-- 11. Hiển thị rental_id, full_name (khách), full_name (nhân viên) và status của các hợp đồng có trạng thái 'PickedUp'.
SELECT P.`Rental_Id`, C.`Full_Name`, S.`Full_Name`, R.`Status`
FROM `rentals` R
INNER JOIN `payments` P ON P.`Rental_Id` = R.`Rental_Id`
INNER JOIN `customers` C ON C.`Costomer_Id` = R. `Customer_Id`
INNER JOIN `staffs` S ON S.`Staff_Id` = R.`Staff_Id`
WHERE R.`Status` = 'PickedUp';
-- Liệt kê tất cả nhân viên và mã hợp đồng họ đã xử lý (bao gồm cả nhân viên chưa có hợp đồng nào)
SELECT S.`Staff_Id`, S.`Full_Name`, GROUP_CONCAT(R.`Rental_Id`) AS `Rentals`
FROM `staffs` S
LEFT JOIN `rentals` R ON R.`Staff_Id` = S.`Staff_Id`
GROUP BY S.`Staff_Id`, S.`Full_Name`;

-- 13. Tính tổng doanh thu (SUM(amount)) thu được từ mỗi phương thức thanh toán.
SELECT `Payment_Method`, SUM(`Amount`) AS `Tổng` FROM `payments`
GROUP BY `Payment_Method`;

-- 14. Thống kê số lượng hợp đồng mỗi nhân viên đã thực hiện. Chỉ hiện người có trên 2 hợp đồng.
SELECT  S. `Staff_Id`, S.`Full_Name`, COUNT(R.`Staff_Id`) AS `Tổng Hợp Đồng`
FROM `rentals` R
INNER JOIN `staffs` S ON S.`Staff_Id` = R.`Staff_Id`
GROUP BY S.`Full_Name`, S.`Staff_Id`
HAVING COUNT(R.`Staff_Id`) >= 2;
-- 15. Tìm nhân viên có lương cơ bản cao hơn mức lương trung bình của toàn công ty.
SELECT S.`Staff_Id`,S.`Full_Name`, S.`Salary_Base`
FROM `staffs` S 
WHERE S.`Salary_Base` > (SELECT AVG(`Salary_Base`) FROM `staffs`);

-- 16. Hiển thị tên khách hàng và tổng tiền họ đã chi trả cho các hợp đồng đã hoàn tất ('Returned').

SELECT C. `Costomer_Id`, C.`Full_Name`, SUM(P.`Amount`) AS `Tổng tiền thu được`
FROM `rentals` R
INNER JOIN `customers` C ON C.`Costomer_Id` = R.`Customer_Id`
INNER JOIN `payments` P ON P.`Rental_Id` = R.`Rental_Id`
WHERE R.`Status` = 'Returned'
GROUP BY C. `Costomer_Id`,C.`Full_Name`;
-- 17. Xuất báo cáo gồm: rental_id, customer_name, staff_name, payment_method và amount.
SELECT R.`Rental_Id`, C. `Full_Name`, S.`Full_Name`, P.`Payment_Method`, P.`Amount`
FROM `rentals` R 
INNER JOIN `payments` P ON P.`Rental_Id` = R.`Rental_Id`
INNER JOIN `customers` C ON C.`Costomer_Id` = R.`Customer_Id`
INNER JOIN `staffs` S ON S.`Staff_Id` = R.`Staff_Id`;