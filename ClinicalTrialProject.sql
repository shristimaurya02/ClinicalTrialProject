CREATE DATABASE IF NOT EXISTS CDMProject;
USE CDMProject;

DROP TABLE IF EXISTS Labs;
DROP TABLE IF EXISTS AdverseEvents;
DROP TABLE IF EXISTS Visits;
DROP TABLE IF EXISTS Subjects;

CREATE TABLE Subjects (
    SubjID VARCHAR(10) NOT NULL,
    SiteID VARCHAR(10),
    IcfDate DATE,
    Age INT,
    Sex VARCHAR(1),
    Arm VARCHAR(20),
    RandDate DATE
);

CREATE TABLE Visits (
    VisitID INT PRIMARY KEY,
    SubjID VARCHAR(10),
    VisitName VARCHAR(30),
    TargetDay INT,
    WindowLow INT,
    WindowHigh INT,
    VisitDate DATE
);

CREATE TABLE AdverseEvents (
    AeID INT PRIMARY KEY,
    SubjID VARCHAR(10),
    AeTerm VARCHAR(100),
    AeStartDate DATE,
    AeEndDate DATE,
    AeSeverity VARCHAR(15),
    AeSerious CHAR(1),
    AeRelated CHAR(1),
    AeOutcome VARCHAR(20)
);

CREATE TABLE Labs (
    LabID INT PRIMARY KEY,
    SubjID VARCHAR(10),
    VisitName VARCHAR(30),
    LabDate DATE,
    LabTest VARCHAR(30),
    LabResult DECIMAL(10,2),
    LabUnit VARCHAR(20),
    NormalLow DECIMAL(10,2),
    NormalHigh DECIMAL(10,2),
    ClinSig CHAR(1)
);

INSERT INTO Subjects (SubjID, SiteID, IcfDate, Age, Sex, Arm, RandDate) VALUES
('SUBJ-001', 'SITE-01', '2026-01-05', 45, 'M', 'Drug A', '2026-01-07'),
('SUBJ-002', 'SITE-01', '2026-01-06', 52, 'F', 'Placebo', '2026-01-08'),
('SUBJ-003', 'SITE-01', '2026-01-08', 38, 'F', 'Drug A', '2026-01-10'),
('SUBJ-004', 'SITE-01', '2026-01-10', 61, 'M', 'Placebo', '2026-01-12'),
('SUBJ-005', 'SITE-02', '2026-01-11', 29, 'F', 'Drug A', '2026-01-13'),
('SUBJ-005', 'SITE-02', '2026-01-11', 29, 'F', 'Drug A', '2026-01-13'),
('SUBJ-006', 'SITE-02', '2026-01-12', 49, 'M', 'Drug A', '2026-01-14'),
('SUBJ-007', 'SITE-02', '2026-01-14', NULL, 'F', 'Placebo', '2026-01-16'),
('SUBJ-008', 'SITE-02', '2026-01-15', 55, 'M', 'Drug A', '2026-01-14'),
('SUBJ-009', 'SITE-03', '2026-01-16', 34, 'F', 'Placebo', '2026-01-18'),
('SUBJ-010', 'SITE-03', '2026-01-18', 67, 'M', 'Drug A', '2026-01-20'),
('SUBJ-011', 'SITE-03', '2026-01-19', 41, 'F', 'Placebo', '2026-01-21'),
('SUBJ-012', 'SITE-03', '2026-01-20', 58, 'M', 'Drug A', '2026-01-22'),
('SUBJ-013', 'SITE-01', '2026-01-22', 46, 'F', 'Placebo', '2026-01-24'),
('SUBJ-014', 'SITE-02', '2026-01-23', 31, 'M', 'Drug A', '2026-01-25'),
('SUBJ-015', 'SITE-03', '2026-01-25', 50, 'F', 'Placebo', '2026-01-27');

INSERT INTO Visits (VisitID, SubjID, VisitName, TargetDay, WindowLow, WindowHigh, VisitDate) VALUES
(1, 'SUBJ-001', 'Baseline', 1, 1, 1, '2026-01-07'),
(2, 'SUBJ-001', 'Week 4', 28, 25, 31, '2026-02-03'),
(3, 'SUBJ-001', 'Week 8', 56, 53, 59, '2026-03-03'),
(4, 'SUBJ-002', 'Baseline', 1, 1, 1, '2026-01-08'),
(5, 'SUBJ-002', 'Week 4', 28, 25, 31, '2026-02-12'),
(6, 'SUBJ-003', 'Baseline', 1, 1, 1, '2026-01-10'),
(7, 'SUBJ-003', 'Week 4', 28, 25, 31, '2026-02-06'),
(8, 'SUBJ-004', 'Baseline', 1, 1, 1, '2026-01-12'),
(9, 'SUBJ-004', 'Week 4', 28, 25, 31, '2026-02-08'),
(10, 'SUBJ-006', 'Baseline', 1, 1, 1, '2026-01-14'),
(11, 'SUBJ-006', 'Week 4', 28, 25, 31, '2026-02-02'),
(12, 'SUBJ-009', 'Baseline', 1, 1, 1, '2026-01-18'),
(13, 'SUBJ-009', 'Week 4', 28, 25, 31, NULL);

INSERT INTO AdverseEvents (AeID, SubjID, AeTerm, AeStartDate, AeEndDate, AeSeverity, AeSerious, AeRelated, AeOutcome) VALUES
(1, 'SUBJ-001', 'Headache', '2026-01-10', '2026-01-12', 'Mild', 'N', 'Y', 'Resolved'),
(2, 'SUBJ-002', 'Nausea', '2026-01-03', '2026-01-05', 'Mild', 'N', 'N', 'Resolved'),
(3, 'SUBJ-003', 'Fatigue', '2026-01-15', NULL, 'Moderate', 'N', 'Y', 'Resolved'),
(4, 'SUBJ-004', 'Dizziness', '2026-01-20', '2026-01-18', 'Mild', 'N', 'N', 'Resolved'),
(5, 'SUBJ-006', 'Chest Pain', '2026-01-25', '2026-01-27', 'Mild', 'Y', 'Y', 'Resolved'),
(6, 'SUBJ-010', 'Rash', '2026-01-22', '2026-01-25', 'Mild', 'N', 'Y', 'Resolved'),
(7, 'SUBJ-999', 'Fever', '2026-01-20', '2026-01-22', 'Moderate', 'N', 'N', 'Resolved');

INSERT INTO Labs (LabID, SubjID, VisitName, LabDate, LabTest, LabResult, LabUnit, NormalLow, NormalHigh, ClinSig) VALUES
(1, 'SUBJ-001', 'Baseline', '2026-01-07', 'ALT', 24.00, 'U/L', 7.00, 56.00, 'N'),
(2, 'SUBJ-001', 'Week 4', '2026-02-03', 'ALT', 88.50, 'U/L', 7.00, 56.00, NULL),
(3, 'SUBJ-002', 'Baseline', '2026-01-08', 'Hemoglobin', 13.50, 'g/dL', 12.00, 15.50, 'N'),
(4, 'SUBJ-003', 'Baseline', '2026-01-10', 'WBC', 6.20, NULL, 4.00, 11.00, 'N'),
(5, 'SUBJ-004', 'Week 4', '2026-02-08', 'Hemoglobin', 9.80, 'g/dL', 13.50, 17.50, NULL),
(6, 'SUBJ-006', 'Baseline', '2026-01-14', 'ALT', 31.00, 'U/L', 7.00, 56.00, 'N'),
(7, 'SUBJ-009', 'Baseline', '2026-01-18', 'WBC', 14.80, '10^9/L', 4.00, 11.00, 'Y'),
(8, 'SUBJ-010', 'Baseline', '2026-01-20', 'ALT', 19.00, 'U/L', 7.00, 56.00, 'N');