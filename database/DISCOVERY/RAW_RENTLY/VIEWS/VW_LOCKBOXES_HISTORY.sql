/*CHANGE*/
DROP VIEW IF EXISTS raw_rently_history_etl.vw_lockboxes;

CREATE OR REPLACE VIEW raw_rently.vw_lockboxes_history AS 
SELECT TRY_TO_NUMBER(NULLIF(lockbox,'null'))	        AS lockbox
      ,NULLIF(address,'null')	                        AS address
      ,TRY_TO_NUMBER(NULLIF(unit,'null'))	            AS unit_number
      ,NULLIF(account,'null')	                        AS account
      ,NULLIF(memo,'null')	                            AS memo
      ,TRY_TO_TIMESTAMP_NTZ(NULLIF(last_activity,'null')) AS last_activity
      ,TRY_TO_TIMESTAMP_NTZ(NULLIF(created_at,'null'))	AS created_at
      ,TRY_TO_TIMESTAMP_NTZ(NULLIF(updated_at,'null'))	AS updated_at
      ,TRY_TO_TIMESTAMP_NTZ(NULLIF(assigned_at,'null'))	AS assigned_at
      ,TRY_TO_NUMBER(NULLIF(manager_id,'null'))	        AS manager_id
      ,NULLIF(last_unshackle_agent,'null')	            AS last_unshackle_agent
      ,NULLIF(extended_codes,'null')	                AS extended_codes
      ,NULLIF(is_lockbox,'null')	                    AS is_lockbox
	  ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                AS etl_inserted_date
      ,CURRENT_USER                                     AS etl_inserted_by 
  FROM raw_rently_history_etl.custom_lockboxes 
 WHERE TRY_TO_NUMBER(NULLIF(lockbox,'null')) IS NOT NULL 
;

/*ROLLBACK*/
DROP VIEW IF EXISTS raw_rently.vw_lockboxes_history;