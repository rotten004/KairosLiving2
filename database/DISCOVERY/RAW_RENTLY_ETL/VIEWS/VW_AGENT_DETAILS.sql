/*CHANGE*/
CREATE OR REPLACE VIEW RAW_RENTLY_ETL.VW_AGENT_DETAILS AS 
SELECT NULLIF((t.$3):fullname::STRING, '')          AS FullName
      ,NULLIF((t.$3):email::STRING, '')             AS Email 
      ,NULLIF((t.$3):voice_phone::STRING, '')       AS Voice_Phone
      ,NULLIF((t.$3):last_sign_in_at::STRING, '')   AS Last_Sign_In_At 
      ,NULLIF((t.$3):role::STRING, '')              AS Role 
      ,NULLIF((t.$3):market::STRING, '')            AS Market
      ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)          AS ETL_INSERTED_DATE
      ,CURRENT_USER()                               AS ETL_INSERTED_BY
FROM RAW_RENTLY_ETL.AGENT_DETAILS_JSON AS t
WHERE FullName IS NOT NULL 
;

/*ROLLBACK*/
DROP VIEW IF EXISTS RAW_RENTLY_ETL.VW_AGENT_DETAILS;