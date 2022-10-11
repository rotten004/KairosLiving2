/*CHANGE*/
CREATE OR REPLACE TABLE raw_rently_etl.phone_inqueries(
    id 					NUMBER,
	property_id 		NUMBER,
	address 			VARCHAR,
	fullname 			NUMBER,
	record_date 		TIMESTAMP_NTZ(9),
	visitor_phone 		NUMBER,
	etl_inserted_date 	TIMESTAMP_NTZ(9) 	NOT NULL DEFAULT CURRENT_TIMESTAMP,
	etl_inserted_by 	VARCHAR 			NOT NULL DEFAULT CURRENT_USER,
	ETL_TASK_KEY        NUMBER(38,0)        NOT NULL
);

/*ROLLBACK*/
SELECT 1;