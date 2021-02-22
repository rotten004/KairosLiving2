/*CHANGE*/
CREATE OR REPLACE VIEW GOOGLE.VW_CLEAN_ADDRESS_INPUT 
AS
/* 
This query identifies the records that will be sent to the Google API for validation. 
ETL_INSERTED_DATE is provided to allow the pipeline to pull only addresses inserted or modified since the last run
*/
SELECT DISTINCT 
        UTILITY.FN_CONVERT_ADDRESS_ID(raw_address__c) AS ADDRESS
        ,ETL_INSERTED_DATE 
FROM salesforce.lead 
WHERE is_current = TRUE AND isdeleted = FALSE AND UPPER(status) = 'RE-PROCESS'
   
UNION 
   
SELECT DISTINCT 
        ADDRESS_FULL_ID   AS ADDRESS
        ,ETL_INSERTED_DATE 
FROM ONE_OFF.DEAL_UPLOAD 
WHERE IS_CURRENT = TRUE
;

/*ROLLBACK*/
CREATE OR REPLACE VIEW google.vw_clean_address_input AS
/*** This query identifies the records that will be sent to the Google API for validation. ***/
SELECT DISTINCT 
       UTILITY.FN_CONVERT_ADDRESS_ID(raw_address__c) AS address 
  FROM salesforce.lead 
 WHERE is_current = true 
   AND isdeleted = false 
   AND UPPER(status) = 'RE-PROCESS'
   
UNION 
   
SELECT DISTINCT ADDRESS_FULL_ID   AS ADDRESS 
FROM ONE_OFF.DEAL_UPLOAD 
WHERE IS_CURRENT = TRUE
;