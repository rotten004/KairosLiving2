/*CHANGE*/
CREATE OR REPLACE TABLE raw_rently.lead_activities_bkp AS 
SELECT * FROM raw_rently.lead_activities;

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_rently.lead_activities_bkp;