-- Checks on ClinicalTrialProjects

-- CHECK 1: Duplicate Subjects
SELECT SubjID, COUNT(*) AS RecordCount
FROM Subjects
GROUP BY SubjID
HAVING COUNT(*) > 1;

-- CHECK 2: Missing Values
SELECT 'Subjects' AS TableName, SubjID, 'Missing Age' AS Issue
FROM Subjects WHERE Age IS NULL
UNION ALL
SELECT 'Visits', SubjID, CONCAT('Missing VisitDate for ', VisitName)
FROM Visits WHERE VisitDate IS NULL
UNION ALL
SELECT 'Labs', SubjID, CONCAT('Missing LabUnit for ', LabTest)
FROM Labs WHERE LabResult IS NOT NULL AND LabUnit IS NULL;

-- CHECK 3: Randomization Before Consent
SELECT SubjID, IcfDate, RandDate
FROM Subjects
WHERE RandDate < IcfDate;

-- CHECK 4: Visits Outside Allowed Window
SELECT
    v.SubjID,
    v.VisitName,
    s.RandDate,
    v.VisitDate,
    DATEDIFF(v.VisitDate, s.RandDate) + 1 AS ActualStudyDay,
    v.WindowLow,
    v.WindowHigh
FROM Visits v
INNER JOIN (SELECT DISTINCT SubjID, RandDate FROM Subjects) s
    ON v.SubjID = s.SubjID
WHERE v.VisitDate IS NOT NULL
  AND (
      DATEDIFF(v.VisitDate, s.RandDate) + 1 < v.WindowLow
      OR DATEDIFF(v.VisitDate, s.RandDate) + 1 > v.WindowHigh
  );

-- CHECK 5: Out-of-Range Labs Missing Clinical Significance Flag
SELECT SubjID, VisitName, LabTest, LabResult, LabUnit, NormalLow, NormalHigh, ClinSig
FROM Labs
WHERE (LabResult < NormalLow OR LabResult > NormalHigh)
  AND ClinSig IS NULL;

-- CHECK 6: AE Start Date Before Consent
SELECT ae.AeID, ae.SubjID, ae.AeTerm, ae.AeStartDate, s.IcfDate
FROM AdverseEvents ae
INNER JOIN (SELECT DISTINCT SubjID, IcfDate FROM Subjects) s
    ON ae.SubjID = s.SubjID
WHERE ae.AeStartDate < s.IcfDate;

-- CHECK 7: Resolved AE Missing End Date
SELECT AeID, SubjID, AeTerm, AeStartDate, AeEndDate, AeOutcome
FROM AdverseEvents
WHERE AeOutcome = 'Resolved' AND AeEndDate IS NULL;

-- CHECK 8: AE End Date Earlier Than Start Date
SELECT AeID, SubjID, AeTerm, AeStartDate, AeEndDate
FROM AdverseEvents
WHERE AeEndDate < AeStartDate;

-- CHECK 9: Serious AE Marked Mild
SELECT AeID, SubjID, AeTerm, AeSeverity, AeSerious
FROM AdverseEvents
WHERE AeSerious = 'Y' AND AeSeverity = 'Mild';

-- CHECK 10: Orphan AE Record Not in Subjects
SELECT ae.AeID, ae.SubjID, ae.AeTerm
FROM AdverseEvents ae
LEFT JOIN (SELECT DISTINCT SubjID FROM Subjects) s
    ON ae.SubjID = s.SubjID
WHERE s.SubjID IS NULL;
