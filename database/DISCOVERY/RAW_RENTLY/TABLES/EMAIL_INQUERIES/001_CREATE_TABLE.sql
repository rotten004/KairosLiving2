/*CHANGE*/
CREATE OR REPLACE TABLE raw_rently.email_inqueries(
    email_inqueries_key		VARCHAR(40) NOT NULL,
    id                  	NUMBER,
	property_id         	NUMBER,
	address             	VARCHAR,
	name            		NUMBER,
	record_date         	TIMESTAMP_NTZ(9),
	visitor_name        	VARCHAR,
	source              	VARCHAR,
	visitor_fullname    	VARCHAR,
	visitor_phone       	VARCHAR,
    etl_inserted_date      	TIMESTAMP_NTZ(9) NOT NULL,
	etl_inserted_by        	VARCHAR(100) NOT NULL,
  	etl_task_key           	NUMBER(38,0) NOT NULL,
 	hash_diff_key          	VARCHAR(40) NOT NULL,

	CONSTRAINT pk_email_inqueries	PRIMARY KEY (email_inqueries_key),
	CONSTRAINT uk_email_inqueries 	UNIQUE (id)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_rently.email_inqueries;