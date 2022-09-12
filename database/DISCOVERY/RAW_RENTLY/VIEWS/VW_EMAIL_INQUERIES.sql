/*CHANGE*/
CREATE OR REPLACE VIEW raw_rently.vw_email_inqueries AS 
SELECT id,
       property_id,
       address,
       name,
       record_date,
       visitor_name,
       source,
       visitor_fullname,
       visitor_phone,
	   etl_inserted_date,
       etl_inserted_by
  FROM raw_rently_etl.email_inqueries
;

/*ROLLBACK*/
DROP VIEW IF EXISTS raw_rently.vw_email_inqueries;