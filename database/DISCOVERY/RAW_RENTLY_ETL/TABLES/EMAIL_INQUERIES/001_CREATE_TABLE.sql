/*CHANGE*/
CREATE OR REPLACE TABLE raw_rently_etl.email_inqueries(
     id                  NUMBER
	,property_id         NUMBER
	,address             VARCHAR
	,name            	 NUMBER
	,record_date         TIMESTAMP_NTZ(9)
	,visitor_name        VARCHAR
	,source              VARCHAR
	,visitor_fullname    VARCHAR
	,visitor_phone       VARCHAR
	,etl_inserted_date 	 TIMESTAMP_NTZ(9)	NOT NULL DEFAULT CURRENT_TIMESTAMP
    ,etl_inserted_by 	 VARCHAR 			NOT NULL DEFAULT CURRENT_USER 
	,ETL_TASK_KEY         NUMBER(38,0)      NOT NULL
)
;

/*ROLLBACK*/
SELECT 1;
