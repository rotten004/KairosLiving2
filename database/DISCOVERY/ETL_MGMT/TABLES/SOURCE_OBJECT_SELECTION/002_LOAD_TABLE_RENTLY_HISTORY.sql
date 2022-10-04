/*CHANGE*/
DELETE FROM etl_mgmt.source_object_selection WHERE system_key LIKE 'Rently%';

INSERT INTO ETL_MGMT.SOURCE_OBJECT_SELECTION (SYSTEM_KEY, DATABASE_NAME, SCHEMA_NAME, OBJECT_NAME, SELECTED, SELECTED_COMMENT)
SELECT DISTINCT 
  SYSTEM_KEY
, DATABASE_NAME
, SCHEMA_NAME
, OBJECT_NAME 
, 1 AS SELECTED
, 'Rently History' AS SELECTED_COMMENT
FROM ETL_MGMT.SOURCE_FIELD_INFO
WHERE SYSTEM_KEY = 'Rently_History' 
  AND OBJECT_NAME IN (
    'Custom_EmailInqueries'
   ,'Custom_Leads'
   ,'Custom_LeadActivities'
   ,'Custom_Lockboxes'
   ,'Custom_PhoneInqueries'
   ,'Custom_Properties'
   ,'Custom_SurveyFeedback'
   ,'Custom_VendorAccess'
   ,'RentlyDailyStatus'
)
ORDER BY object_name 
;

/*ROLLBACK*/
SELECT 1;