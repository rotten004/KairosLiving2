/*CHANGE*/
CREATE OR REPLACE TABLE raw_rently_etl.email_inqueries(
    id                  VARCHAR,
	property_id         VARCHAR,
	address             VARCHAR,
	name            	VARCHAR,
	record_date         VARCHAR,
	visitor_name        VARCHAR,
	source              VARCHAR,
	visitor_phone       VARCHAR,
	visitor_fullname    VARCHAR,
    etl_inserted_by 	VARCHAR 		NOT NULL DEFAULT CURRENT_USER, 
	etl_inserted_dtm 	TIMESTAMP_NTZ 	NOT NULL DEFAULT CURRENT_TIMESTAMP
);

/*ROLLBACK*/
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
    etl_inserted_by 	VARCHAR 		NOT NULL DEFAULT CURRENT_USER, 
	etl_inserted_dtm 	TIMESTAMP_NTZ 	NOT NULL DEFAULT CURRENT_TIMESTAMP
);
