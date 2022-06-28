/*CHANGE*/
CREATE OR REPLACE TABLE raw_rently_etl.lockboxes(
    lockbox                 VARCHAR,
	address                 VARCHAR,
	unit_number             VARCHAR,
	account                 VARCHAR,
	memo                    VARCHAR,
	last_activity           VARCHAR,
	created_at              VARCHAR,
	updated_at              VARCHAR,
	assigned_at             VARCHAR,
	manager_id              VARCHAR,
	last_unshackle_agent    VARCHAR,
	extended_codes          VARCHAR,
	is_lockbox              VARCHAR,
    etl_inserted_by 		VARCHAR 		NOT NULL DEFAULT CURRENT_USER, 
	etl_inserted_dtm 		TIMESTAMP_NTZ 	NOT NULL DEFAULT CURRENT_TIMESTAMP
);

/*ROLLBACK*/
CREATE OR REPLACE TABLE raw_rently_etl.lockboxes(
    lockbox                 NUMBER,
	address                 VARCHAR,
	unit_number             NUMBER,
	account                 VARCHAR,
	memo                    VARCHAR,
	last_activity           TIMESTAMP_TZ,
	created_at              TIMESTAMP_TZ,
	updated_at              TIMESTAMP_TZ,
	assigned_at             TIMESTAMP_TZ,
	manager_id              NUMBER,
	last_unshackle_agent    VARCHAR,
	extended_codes          VARCHAR,
	is_lockbox              VARCHAR,
    etl_inserted_by 		VARCHAR 		NOT NULL DEFAULT CURRENT_USER, 
	etl_inserted_dtm 		TIMESTAMP_NTZ 	NOT NULL DEFAULT CURRENT_TIMESTAMP
);