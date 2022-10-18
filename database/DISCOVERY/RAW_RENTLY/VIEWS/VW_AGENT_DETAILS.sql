/*CHANGE*/
CREATE OR REPLACE VIEW RAW_RENTLY.VW_AGENT_DETAILS AS 
SELECT FullName
      ,UTILITY.FN_VALID_EMAIL(Email)                                AS Email  
      ,NULLIF(UTILITY.FN_PHONE_NUMBER_TO_NUMERIC(Voice_Phone),0)    AS Voice_Phone 
      ,TRY_TO_TIMESTAMP(last_sign_in_at)                            AS Last_Sign_In_At 
      ,Role 
      ,Market
      ,ETL_INSERTED_DATE
      ,ETL_INSERTED_BY
      ,ETL_TASK_KEY                             
FROM RAW_RENTLY_ETL.AGENT_DETAILS 
;

/*ROLLBACK*/
DROP VIEW IF EXISTS RAW_RENTLY.VW_AGENT_DETAILS;