/*CHANGE*/
CREATE OR REPLACE TABLE raw_rently.lockboxes(
    lockbox_key				VARCHAR,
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
    etl_inserted_date      	TIMESTAMP_NTZ(9) NOT NULL,
	etl_inserted_by        	VARCHAR(100) NOT NULL,
  	etl_task_key           	NUMBER(38,0) NOT NULL,
 	hash_diff_key          	VARCHAR(40),

	CONSTRAINT pk_lockboxes	PRIMARY KEY (lockbox_key),
	CONSTRAINT uk_lockboxes UNIQUE (lockbox)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_rently.lockboxes;