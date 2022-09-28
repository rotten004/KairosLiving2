/*CHANGE*/
DROP VIEW IF EXISTS raw_rently_history_etl.vw_leads;

CREATE OR REPLACE VIEW raw_rently.vw_leads_history AS 
SELECT TRY_TO_NUMBER(NULLIF(id,'null'))                      AS id
      ,NULLIF(fullname,'null')                               AS fullname
      ,NULLIF(status,'null')                                 AS status
      ,TRY_TO_NUMBER(NULLIF(phone,'null'))                   AS phone
      ,NULLIF(email,'null')                                  AS email
      ,NULLIF(assigned_agent,'null')                         AS assigned_agent
      ,NULLIF(creditcard,'null')                             AS creditcard
      ,TRY_TO_TIMESTAMP_NTZ(NULLIF(lead_created_at,'null'))   AS lead_created_at
      ,NULLIF(comments,'null')                               AS comments
      ,NULLIF(account,'null')                                AS account
      ,TRY_TO_TIMESTAMP_NTZ(NULLIF(updated_at,'null'))        AS updated_at
	  ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                   AS etl_inserted_date
      ,CURRENT_USER                                          AS etl_inserted_by
  FROM raw_rently_history_etl.custom_leads 
 WHERE TRY_TO_NUMBER(NULLIF(id,'null')) IS NOT NULL 
;
/*ROLLBACK*/
DROP VIEW IF EXISTS raw_rently.vw_leads_history;