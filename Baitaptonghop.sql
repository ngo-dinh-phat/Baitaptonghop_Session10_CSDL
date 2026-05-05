-- THAO TÁC 1: TẠO BẢNG

CREATE TABLE Patients (
    Patient_ID VARCHAR(5) PRIMARY KEY,
    Full_Name VARCHAR(100) NOT NULL,
    Admission_Time DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Vitals_Logs (
    Log_ID INT AUTO_INCREMENT PRIMARY KEY,
    Patient_ID VARCHAR(5),
    Heart_Rate INT,
    Blood_Pressure VARCHAR(10),
    Record_Time DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID)
);


-- Dữ liệu mẫu

INSERT INTO Patients VALUES 
('BN001', 'Nguyen Van A', NOW()),
('BN002', 'Tran Thi B', NOW()),
('BN003', 'Le Van C', NOW());

INSERT INTO Vitals_Logs (Patient_ID, Heart_Rate, Blood_Pressure)
VALUES 
('BN001', 80, '120/80'),
('BN002', 130, '140/90');


-- THAO TÁC 2: TẠO INDEX

CREATE INDEX idx_patient_time 
ON Vitals_Logs(Patient_ID, Record_Time);


-- THAO TÁC 3: TẠO VIEW

CREATE VIEW ER_Dashboard_View AS
SELECT 
    p.Patient_ID,
    p.Full_Name,

    -- Nếu chưa có dữ liệu
    IFNULL(v.Heart_Rate, 'Pending') AS Heart_Rate,

    v.Blood_Pressure,
    v.Record_Time,

    -- Phân loại
    CASE 
        WHEN v.Heart_Rate > 120 OR v.Heart_Rate < 50 THEN 'CRITICAL'
        ELSE 'STABLE'
    END AS Urgency_Level

FROM Patients p
LEFT JOIN Vitals_Logs v
ON p.Patient_ID = v.Patient_ID;


-- THAO TÁC 4: KIỂM TRA VIEW

SELECT * FROM ER_Dashboard_View;

UPDATE ER_Dashboard_View
SET Heart_Rate = 100
WHERE Patient_ID = 'BN001';

INSERT INTO ER_Dashboard_View (Patient_ID, Full_Name)
VALUES ('BN004', 'Test');