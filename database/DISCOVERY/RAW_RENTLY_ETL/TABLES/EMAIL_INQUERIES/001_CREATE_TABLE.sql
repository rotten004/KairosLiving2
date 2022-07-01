/*CHANGE*/
CREATE OR REPLACE TABLE raw_rently_etl.email_inqueries(
    id                  NUMBER,
	property_id         NUMBER,
	address             VARCHAR,
	name            	NUMBER,
	record_date         TIMESTAMP_TZ,
	visitor_name        VARCHAR,
	source              VARCHAR,
	visitor_phone       VARCHAR,
	visitor_fullname    VARCHAR,
	etl_inserted_date 	TIMESTAMP_NTZ(9)	NOT NULL DEFAULT CURRENT_TIMESTAMP,
    etl_inserted_by 	VARCHAR 			NOT NULL DEFAULT CURRENT_USER 
)
;

/*ROLLBACK*/
SELECT 1;
