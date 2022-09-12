/*CHANGE*/
CREATE OR REPLACE VIEW raw_rently.vw_phone_inqueries AS 
SELECT id,
       property_id,
       address,
       fullname,
       record_date,
       visitor_phone,
       etl_inserted_date,
       etl_inserted_by 
  FROM raw_rently_etl.phone_inqueries
;

/*ROLLBACK*/
DROP VIEW IF EXISTS raw_rently.vw_rently_phone_inqueries;