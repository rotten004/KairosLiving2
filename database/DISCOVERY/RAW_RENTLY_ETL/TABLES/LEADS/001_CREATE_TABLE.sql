/*CHANGE*/
CREATE OR REPLACE TABLE raw_rently_etl.leads (
	id                  NUMBER,
	fullname            VARCHAR,
	status              VARCHAR,
	phone               NUMBER,
	email               VARCHAR,
	assigned_agent      VARCHAR,
	creditcard          VARCHAR,
	lead_created_at     TIMESTAMP_NTZ(9),
	comments            VARCHAR,
	account             VARCHAR,
	updated_at          TIMESTAMP_NTZ(9),
	etl_inserted_date 	TIMESTAMP_NTZ(9) 	NOT NULL DEFAULT CURRENT_TIMESTAMP,
    etl_inserted_by 	VARCHAR 			NOT NULL DEFAULT CURRENT_USER,
	ETL_TASK_KEY        NUMBER(38,0)        NOT NULL
);

/*ROLLBACK*/
SELECT 1;