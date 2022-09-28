/*CHANGE*/
drop view if exists raw_rently_history_etl.vw_vendor_access;

CREATE OR REPLACE VIEW raw_rently.vw_vendor_access_history AS 
SELECT TRY_TO_NUMBER(NULLIF(id,'null'))	                AS id
      ,NULLIF(vendor,'null')	                        AS name
      ,TRY_TO_TIMESTAMP_NTZ(NULLIF(call_in_date,'null')) AS call_in_date
      ,NULLIF(phone,'null')	                            AS phone
      ,NULLIF(property,'null')	                        AS property
      ,TRY_TO_NUMBER(NULLIF(lockbox,'null'))	        AS lockbox
      ,TRY_TO_NUMBER(NULLIF(unit_nbr,'null'))	        AS unit_number
      ,NULLIF(accesstype,'null')	                    AS accesstype
      ,NULL                                             AS vendor_phone
      ,NULL	                                            AS vendor_email
	  ,CURRENT_TIMESTAMP::TIMESTAMP_NTZ(9)                                AS etl_inserted_date
      ,CURRENT_USER                                     AS etl_inserted_by 
  FROM raw_rently_history_etl.custom_vendoraccess    
 WHERE TRY_TO_NUMBER(NULLIF(id,'null')) IS NOT NULL
;

/*ROLLBACK*/
DROP VIEW IF EXISTS raw_rently.vw_vendor_access_history;