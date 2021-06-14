/*CHANGE*/
CREATE OR REPLACE TABLE admin.zip_filter (
	table_key               VARCHAR(40)			NOT NULL
	,zip                    VARCHAR(10) 		NOT NULL
	,etl_task_key           NUMBER(38,0) 		NOT NULL
	,etl_inserted_date      TIMESTAMP_NTZ(9) 	NOT NULL
	,etl_inserted_by        VARCHAR(100) 		NOT NULL
	,is_current             BOOLEAN 			NOT NULL
	,hash_diff_key          VARCHAR(40)

	,CONSTRAINT PK_zip_filter PRIMARY KEY (table_key)
	,CONSTRAINT AK1_zip_filter UNIQUE (zip)
);

/*ROLLBACK*/
