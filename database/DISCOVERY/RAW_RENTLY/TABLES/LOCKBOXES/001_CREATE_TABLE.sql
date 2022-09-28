/*CHANGE*/
CREATE OR REPLACE TABLE raw_rently.lockboxes(
    lockbox_key				VARCHAR,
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
	etl_inserted_date 		TIMESTAMP_NTZ(9) 	NOT NULL,
    etl_inserted_by 		VARCHAR 			NOT NULL,
  	etl_task_key           	NUMBER(38,0) 		NOT NULL,
 	hash_diff_key          	VARCHAR(40),

	CONSTRAINT pk_lockboxes	PRIMARY KEY (lockbox_key),
	CONSTRAINT uk_lockboxes UNIQUE (lockbox)
);

/*ROLLBACK*/
SELECT 1;