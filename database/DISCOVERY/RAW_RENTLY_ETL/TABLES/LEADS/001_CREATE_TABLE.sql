/*CHANGE*/
CREATE OR REPLACE TABLE raw_rently_etl.leads (
	id                  VARCHAR,
	fullname            VARCHAR,
	status              VARCHAR,
	phone               VARCHAR,
	email               VARCHAR,
	assigned_agent      VARCHAR,
	creditcard          VARCHAR,
	lead_created_at     VARCHAR,
	comments            VARCHAR,
	account             VARCHAR,
	updated_at          VARCHAR,
    etl_inserted_by 	VARCHAR 		NOT NULL DEFAULT CURRENT_USER, 
	etl_inserted_dtm 	TIMESTAMP_NTZ 	NOT NULL DEFAULT CURRENT_TIMESTAMP
);

/*ROLLBACK*/
CREATE OR REPLACE TABLE raw_rently_etl.leads (
	id                  NUMBER,
	fullname            VARCHAR,
	status              VARCHAR,
	phone               NUMBER,
	email               VARCHAR,
	assigned_agent      VARCHAR,
	creditcard          VARCHAR,
	lead_created_at     TIMESTAMP_TZ,
	comments            VARCHAR,
	account             VARCHAR,
	updated_at          TIMESTAMP_TZ,
    etl_inserted_by 	VARCHAR 		NOT NULL DEFAULT CURRENT_USER, 
	etl_inserted_dtm 	TIMESTAMP_NTZ 	NOT NULL DEFAULT CURRENT_TIMESTAMP
);
