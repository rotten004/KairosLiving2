/*CHANGE*/
CREATE OR REPLACE VIEW stage.vw_hub_agent AS 
WITH src AS (
    SELECT agent_key,
          listing_office_name,
          listing_agent_name,
          listing_agent_phone,
          listing_agent_email,
          etl_inserted_date,
          CONVERT_TIMEZONE('UTC', CURRENT_TIMESTAMP)::TIMESTAMP_NTZ AS etl_inserted_by,
          etl_task_key,
          SHA1(UPPER(CONCAT(
            TRIM(NVL(listing_office_name::STRING, 'UNKNOWN')), '|',
            TRIM(NVL(listing_agent_name::STRING, 'UNKNOWN')), '|',
            TRIM(NVL(listing_agent_phone::STRING, 'UNKNOWN')), '|',
            TRIM(NVL(listing_agent_email::STRING, 'UNKNOWN'))
        ))) AS hash_diff_key
      FROM stage.hub_agent
)
--no changes
SELECT tgt.*
  FROM dv.hub_agent tgt
  LEFT JOIN src ON tgt.agent_key = src.agent_key
 WHERE src.agent_key IS NULL                                    --no new record to process
    OR src.hash_diff_key = tgt.hash_diff_key                    --no changes

UNION ALL

--inserts/updates
SELECT src.*
  FROM src
  LEFT JOIN dv.hub_agent tgt ON src.agent_key = tgt.agent_key
 WHERE tgt.agent_key IS NULL                                    --inserts
    OR tgt.hash_diff_key <> src.hash_diff_key                   --updates
;

/*ROLLBACK*/
CREATE OR REPLACE VIEW STAGE.VW_HUB_AGENT as (
/***********************************************************************************************
VIEW:            VW_HUB_AGENT


DESCRIPTION:     AGENT HUB

NOTES:--1) PULL ALL CTE RECORDS WHERE SRC.PK = TGT.PK AND NOT IN TGT, SET ISCURRENT = 1
      --2) PULL ALL LEGACY TGT RECORDS WHERE ISCURRENT = 0
      --3) PULL ALL TGT RECORDS WHERE SRC.PK = TGT.PK AND THE HASH KEYS DIFFER, THEN SET ISCURRENT = 0, EFFECTIVE_DATE = CHANGE DATE
      --4) PULL ALL TGT RECORDS WHERE SRC.PK = TGT.PK AND THE HASH KEYS ARE THE SAME OR ARE NOT IN THE SRC TABLE,
      --   THEN ISCURRENT = TGT.ISCURRENT (WHICH SHOULD BE 1)

DATE             AUTHOR              DESCRIPTION
----------       --------------      --------------------------------------------------------
07/27/20       APTITIVE            INITIAL VERSION
08/28/20       APTITVE             UPDATED KEYS
***********************************************************************************************/
-- Lead Feed
SELECT
 DISTINCT L.AGENT_KEY AS AGENT_KEY
    , -1 AS ETL_TASK_KEY
   , CONVERT_TIMEZONE('UTC', CURRENT_TIMESTAMP)::TIMESTAMP_NTZ AS ETL_INSERTED_DATE
   , CURRENT_USER  AS ETL_INSERTED_BY
FROM DV.SAT_AGENT_HC L
-- FILTER OUT LATEST RECORDS
WHERE L.IS_CURRENT = TRUE -- IF THERE ARE 2 NON CURRENT RECORDS, WE DONT WANT BOTH INSERTED
AND AGENT_KEY NOT IN (SELECT AGENT_KEY
                              FROM DV.HUB_AGENT)
  
UNION 
  
-- ONE OFF
 SELECT 
  DISTINCT L.AGENT_KEY AS AGENT_KEY
    ,-1  AS ETL_TASK_KEY
   , CONVERT_TIMEZONE('UTC', CURRENT_TIMESTAMP)::TIMESTAMP_NTZ AS ETL_INSERTED_DATE
   , CURRENT_USER  AS ETL_INSERTED_BY
FROM DV.SAT_AGENT_ONE_OFF L
-- FILTER OUT LATEST RECORDS
WHERE L.IS_CURRENT = TRUE -- IF THERE ARE 2 NON CURRENT RECORDS, WE DONT WANT BOTH INSERTED
AND AGENT_KEY NOT IN (SELECT AGENT_KEY
                              FROM DV.HUB_AGENT)
 
  UNION 
  
-- SWIFT
  SELECT DISTINCT L.AGENT_KEY AS AGENT_KEY
    , -1 AS ETL_TASK_KEY
   , CONVERT_TIMEZONE('UTC', CURRENT_TIMESTAMP)::TIMESTAMP_NTZ AS ETL_INSERTED_DATE
   , CURRENT_USER  AS ETL_INSERTED_BY
FROM DV.SAT_AGENT_SWIFT L
-- FILTER OUT LATEST RECORDS
WHERE L.IS_CURRENT = TRUE -- IF THERE ARE 2 NON CURRENT RECORDS, WE DONT WANT BOTH INSERTED
AND AGENT_KEY NOT IN (SELECT AGENT_KEY
                              FROM DV.HUB_AGENT)
  

  );