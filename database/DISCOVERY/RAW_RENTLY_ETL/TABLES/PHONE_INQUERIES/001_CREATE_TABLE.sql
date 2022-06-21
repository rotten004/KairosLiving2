/*CHANGE*/
CREATE OR REPLACE TABLE raw_rently_etl.phone_inqueries(
    id 					NUMBER,
	property_id 		NUMBER,
	address 			VARCHAR,
	fullname 			NUMBER,
	record_date 		TIMESTAMP_TZ,
	visitor_phone 		NUMBER,
	etl_inserted_by 	VARCHAR 		NOT NULL DEFAULT CURRENT_USER, 
	etl_inserted_dtm 	TIMESTAMP_NTZ 	NOT NULL DEFAULT CURRENT_TIMESTAMP
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_rently_etl.phone_inqueries;