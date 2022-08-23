/*CHANGE*/
CREATE OR REPLACE VIEW raw_freshdesk_etl.vw_agents  AS 
WITH CTE AS (
    SELECT metadata$filename    AS FILEDATA 
          ,PARSE_JSON($1)       AS ROWDATA 
      FROM @STAGE.AZSTAGE/freshdesk/agents/ (FILE_FORMAT => 'STAGE.JSON_FORMAT') AS a 
) 
SELECT TRY_TO_NUMBER(ROWDATA:id::STRING,38,0)                           AS ID 
      ,TRY_TO_NUMBER(ROWDATA:agent_level_id::STRING,38,0)               AS AGENT_LEVEL_ID 
      ,TRY_TO_TIMESTAMP(ROWDATA:stats:available_since::STRING)          AS AVAILABLE_SINCE 
      ,TRY_TO_BOOLEAN(ROWDATA:contact:active::STRING)                   AS CONTACT_ACTIVE
      ,TRY_TO_TIMESTAMP(ROWDATA:contact:created_at::STRING)             AS CONTACT_CREATED_AT 
      ,NULLIF(ROWDATA:contact:email::STRING,'null')                     AS CONTACT_EMAIL 
      ,NULLIF(ROWDATA:contact:job_title::STRING,'null')                 AS CONTACT_JOB_TITLE 
      ,NULLIF(ROWDATA:contact:language::STRING,'null')                  AS CONTACT_LANGUAGE 
      ,TRY_TO_TIMESTAMP(ROWDATA:contact:last_login_at::STRING)          AS CONTACT_LAST_LOGIN_AT 
      ,NULLIF(ROWDATA:contact:mobile::STRING,'null')                    AS CONTACT_MOBILE 
      ,NULLIF(ROWDATA:contact:name::STRING,'null')                      AS CONTACT_NAME 
      ,NULLIF(ROWDATA:contact:time_zone::STRING,'null')                 AS CONTACT_TIME_ZONE 
      ,TRY_TO_TIMESTAMP(ROWDATA:contact:updated_at::STRING)             AS CONTACT_UPDATED_AT 
      ,TRY_TO_TIMESTAMP(ROWDATA:created_at::STRING)                     AS CREATED_AT 
      ,TRY_TO_TIMESTAMP(ROWDATA:last_active_at::STRING)                 AS LAST_ACTIVE_AT 
      ,TRY_TO_BOOLEAN(ROWDATA:occasional::STRING)                       AS OCCASIONAL 
      ,ROWDATA:signature::STRING                                        AS SIGNATURE 
      ,TRY_TO_NUMBER(ROWDATA:ticket_scope::STRING,4,0)                  AS TICKET_SCOPE 
      ,ROWDATA:type::STRING                                             AS TYPE 
      ,TRY_TO_TIMESTAMP(ROWDATA:updated_at::STRING)                     AS UPDATED_AT 
      ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                              AS ETL_INSERTED_DATE 
      ,CURRENT_USER()                                                   AS ETL_INSERTED_BY 
FROM CTE 
WHERE ID IS NOT NULL 
QUALIFY ROW_NUMBER() OVER (PARTITION BY ID ORDER BY NVL(UPDATED_AT,'1900-01-01'::TIMESTAMP_NTZ(9)) DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS raw_freshdesk_etl.vw_agents;