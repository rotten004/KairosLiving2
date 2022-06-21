/*CHANGE*/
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

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_rently_etl.lockboxes;