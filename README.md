# ClinicalTrialProject

I made this small MySQL project to practice the kind of data checking and cleaning work done in Clinical Data Management (CDM). 

All the data here is completely made up (synthetic)—no real patient info. I built it to practice writing SQL edit checks and finding common errors across linked clinical trial tables.

## What's in the database (`CDMProject`)
There are 4 basic tables linked by `SubjID`:
- **Subjects** - basic patient details, consent date, randomization date, and treatment arm.
- **Visits** - visit dates along with the allowed day window (`WindowLow` and `WindowHigh`).
- **AdverseEvents** - side effects, start/end dates, severity, seriousness, and outcome.
- **Labs** - lab test results, units, normal ranges, and the `ClinSig` flag.

## The 10 edit checks I wrote
I added a few deliberate mistakes into the fake data and wrote SQL queries in `ClinicalTrialProject_EditChecks.sql` to catch them:
1. Duplicate Subject IDs
2. Missing required fields
3. Randomization date before consent date
4. Visits outside the allowed window
5. Out-of-range lab values missing a clinical significance flag
6. AE start date before consent date
7. Resolved AE with no end date
8. AE end date before start date
9. Serious AE marked as Mild 
10. Orphan AE record where the `SubjID` isn't in `Subjects`

## Files
- `ClinicalTrialProject.sql` - creates the `CDMProject` database, the 4 tables, and inserts the sample data.
- `ClinicalTrialProject_EditChecks.sql` - the 10 MySQL queries that flag the issues above.

## How to run it
Open `ClinicalTrialProject.sql` in MySQL Workbench or the MySQL Command Line Client and run it to set up the tables. Then run the queries in `ClinicalTrialProject_EditChecks.sql` one by one to see the flagged rows.
