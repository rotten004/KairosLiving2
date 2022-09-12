/*CHANGE*/
DROP VIEW IF EXISTS raw_rently_history_etl.vw_email_inqueries;

CREATE OR REPLACE VIEW raw_rently.vw_email_inqueries_history AS
SELECT TRY_TO_NUMBER(NULLIF(id,'null'))                 AS id
      ,TRY_TO_NUMBER(NULLIF(property_id,'null'))	    AS property_id
      ,NULLIF(address,'null')                           AS address
      ,TRY_TO_NUMBER(NULLIF(fullname,'null'))	        AS name
      ,TRY_TO_TIMESTAMP_TZ(NULLIF(record_date,'null'))  AS record_date
      ,NULLIF(visitor_name,'null')                      AS visitor_name
      ,NULLIF(source,'null')                            AS source
      ,NULLIF(visitor_fullname,'null')	                AS visitor_fullname
      ,NULLIF(visitor_phone,'null')                     AS visitor_phone
	  ,CURRENT_TIMESTAMP                                AS etl_inserted_date
      ,CURRENT_USER                                     AS etl_inserted_by
  FROM raw_rently_history_etl.custom_emailinqueries
 WHERE TRY_TO_NUMBER(NULLIF(id,'null')) IS NOT NULL 
;

/*ROLLBACK*/
DROP VIEW IF EXISTS raw_rently.vw_email_inqueries_history;