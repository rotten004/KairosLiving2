/*CHANGE*/
CREATE OR REPLACE TABLE raw_rently_etl.lockboxes(
    lockbox                 NUMBER,
	address                 VARCHAR,
	unit_number             NUMBER,
	account                 VARCHAR,
	memo                    VARCHAR,
	last_activity           TIMESTAMP_NTZ(9),
	created_at              TIMESTAMP_NTZ(9),
	updated_at              TIMESTAMP_NTZ(9),
	assigned_at             TIMESTAMP_NTZ(9),
	manager_id              NUMBER,
	last_unshackle_agent    VARCHAR,
	extended_codes          VARCHAR,
	is_lockbox              VARCHAR,
	etl_inserted_date 		TIMESTAMP_NTZ(9) 	NOT NULL DEFAULT CURRENT_TIMESTAMP,
    etl_inserted_by 		VARCHAR 			NOT NULL DEFAULT CURRENT_USER,
	ETL_TASK_KEY        	NUMBER(38,0)        NOT NULL
);

/*ROLLBACK*/
SELECT 1;