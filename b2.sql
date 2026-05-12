
CREATE DATABASE ss10_bt2;
USE ss10_bt2;

CREATE TABLE Patients (
    ID INT PRIMARY KEY AUTO_INCREMENT,
    Full_Name VARCHAR(100),
    Phone VARCHAR(20),
    Age INT,
    Address VARCHAR(255)
);

DELIMITER $$
CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 500000 DO
        INSERT INTO Patients
        (Full_Name, Phone, Age, Address)
        VALUES
        (
            CONCAT('Patient ', i),
            CONCAT('090', FLOOR(RAND() * 10000000)),
            FLOOR(RAND() * 80) + 1,
            'Ho Chi Minh City'
        );

        SET i = i + 1;
    END WHILE;
END $$
DELIMITER ;
-- Gọi procedure để nạp dữ liệu
CALL SeedPatients();

SELECT COUNT(*) AS TotalPatients
FROM Patients;

EXPLAIN ANALYZE
SELECT *
FROM Patients
WHERE Phone = '0901234567';

CREATE INDEX idx_phone
ON Patients(Phone);

EXPLAIN ANALYZE
SELECT *
FROM Patients
WHERE Phone = '0901234567';

INSERT INTO Patients
(Full_Name, Phone, Age, Address)
VALUES
('New Patient', '0909999999', 30, 'Ha Noi');

DROP INDEX idx_phone
ON Patients;

INSERT INTO Patients
(Full_Name, Phone, Age, Address)
VALUES
('Another Patient', '0908888888', 25, 'Da Nang');
