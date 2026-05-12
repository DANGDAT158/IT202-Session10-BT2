DROP DATABASE IF EXISTS HospitalIndex_db;
CREATE DATABASE HospitalIndex_db;
USE HospitalIndex_db;

CREATE TABLE Patients (
    Patient_ID INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(100) NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    Age INT,
    Address VARCHAR(255)
);

-- PROCEDURE CHÈN 500.000 DÒNG DỮ LIỆU MẪU
DELIMITER //

CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 500000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (
            CONCAT('Patient ', i),
            CONCAT('090', LPAD(i, 7, '0')),
            FLOOR(RAND() * 100),
            'Ho Chi Minh City'
        );

        SET i = i + 1;
    END WHILE;
END //

DELIMITER ;

CALL SeedPatients();

SELECT COUNT(*) AS TotalPatients
FROM Patients;

-- KIỂM TRA TRUY VẤN TRƯỚC KHI TẠO INDEX
EXPLAIN
SELECT *
FROM Patients
WHERE Phone = '0900001000';

SELECT *
FROM Patients
WHERE Phone = '0900001000';

-- TẠO INDEX TRÊN CỘT PHONE
CREATE INDEX idx_phone
ON Patients(Phone);

-- KIỂM TRA TRUY VẤN SAU KHI TẠO INDEX
EXPLAIN
SELECT *
FROM Patients
WHERE Phone = '0900001000';

SELECT *
FROM Patients
WHERE Phone = '0900001000';

-- PROCEDURE CHÈN 1.000 DÒNG ĐỂ ĐO TỐC ĐỘ INSERT
DELIMITER //

CREATE PROCEDURE Insert1000Patients()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 1000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (
            CONCAT('New Patient ', i),
            CONCAT('099', LPAD(i, 7, '0')),
            FLOOR(RAND() * 100),
            'Ha Noi'
        );

        SET i = i + 1;
    END WHILE;
END //

DELIMITER ;

-- ĐO TỐC ĐỘ INSERT KHI CÓ INDEX
CALL Insert1000Patients();

-- XÓA INDEX
DROP INDEX idx_phone ON Patients;

-- ĐO TỐC ĐỘ INSERT KHI KHÔNG CÓ INDEX
CALL Insert1000Patients();

-- KIỂM TRA INDEX HIỆN CÓ
SHOW INDEX FROM Patients;