/*CHANGE*/
CREATE OR REPLACE TABLE stage.google_clean_address (
	 place_id                   VARCHAR(255) 	 NOT NULL
	,original_address_id        VARCHAR(255)
	,formatted_address_id       VARCHAR(255)
	,formatted_address          VARCHAR(255)
	,street_number              VARCHAR(255)
	,street_name                VARCHAR(255)
	,city                       VARCHAR(255)
	,state_code                 VARCHAR(255)
	,zip                        VARCHAR(255)
	,county                     VARCHAR(255)
	,longitude                  VARCHAR(255)
	,latitude                   VARCHAR(255)
	,etl_inserted_date          TIMESTAMP_NTZ(9) NOT NULL
	,etl_inserted_by            VARCHAR(100) 	 NOT NULL
	,is_processed               BOOLEAN
	,etl_task_key               NUMBER(38,0) 	 NOT NULL
);

/*ROLLBACK*/
DROP TABLE IF EXISTS stage.google_clean_address
;