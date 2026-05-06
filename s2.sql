CREATE DATABASE IF NOT EXISTS clinical_management;
USE clinical_management;

CREATE TABLE patient_profile (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100),
    contact_no VARCHAR(20),
    age_years INT,
    residence_address VARCHAR(255)
);

DELIMITER //
CREATE PROCEDURE generate_test_data()
BEGIN
    DECLARE counter INT DEFAULT 1;
    WHILE counter <= 500000 DO
        INSERT INTO patient_profile (full_name, contact_no, age_years, residence_address)
        VALUES (
            CONCAT('Patient_Ref_', counter), 
            CONCAT('0', FLOOR(100000000 + RAND() * 899999999)), 
            FLOOR(1 + RAND() * 85), 
            'Ho Chi Minh City'
        );
        SET counter = counter + 1;
    END WHILE;
END //
DELIMITER ;

CALL generate_test_data();

EXPLAIN SELECT patient_id, full_name, contact_no, age_years, residence_address 
FROM patient_profile 
WHERE contact_no = '0981234567';

CREATE INDEX idx_contact_search ON patient_profile(contact_no);

EXPLAIN SELECT patient_id, full_name, contact_no, age_years, residence_address 
FROM patient_profile 
WHERE contact_no = '0981234567';

DELIMITER //
CREATE PROCEDURE monitor_insert_latency()
BEGIN
    DECLARE k INT DEFAULT 1;
    WHILE k <= 1000 DO
        INSERT INTO patient_profile (full_name, contact_no, age_years, residence_address)
        VALUES ('System Test', '0000000000', 30, 'Hanoi Capital');
        SET k = k + 1;
    END WHILE;
END //
DELIMITER ;

SET @start_mark = NOW(6);
CALL monitor_insert_latency();
SET @end_mark = NOW(6);

SELECT TIMEDIFF(@end_mark, @start_mark) AS execution_duration;