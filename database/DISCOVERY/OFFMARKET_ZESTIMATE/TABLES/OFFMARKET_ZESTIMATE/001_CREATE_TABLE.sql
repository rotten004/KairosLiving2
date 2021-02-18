/*CHANGE*/
DROP TABLE IF EXISTS zillow.offmarket_zestimate;

CREATE OR REPLACE TABLE offmarket_zestimate.offmarket_zestimate (
	 table_key                  VARCHAR(40)			NOT NULL
	,address_full               VARCHAR(255) 		NOT NULL
	,offmarket_zestimate        NUMBER(38,0)
	,etl_inserted_date          TIMESTAMP_NTZ(9) 	NOT NULL
	,etl_inserted_by            VARCHAR(100) 		NOT NULL
	,is_current                 BOOLEAN 			NOT NULL
	,etl_task_key               NUMBER(38,0) 		NOT NULL
	,hash_diff_key              VARCHAR(40)			NOT NULL
	,CONSTRAINT PK_offmarket_zestimate PRIMARY KEY (table_key)
	,CONSTRAINT AK1_offmarket_zestimate UNIQUE (address_full, etl_inserted_date)
);

/*ROLLBACK*/
create or replace TABLE offmarket_zestimate.OFFMARKET_ZESTIMATE (
	TABLE_KEY VARCHAR(40),
	ADDRESS VARCHAR(255) NOT NULL,
	OFFMARKET_ZESTIMATE NUMBER(38,0),
	ETL_TASK_KEY NUMBER(38,0) NOT NULL,
	ETL_INSERTED_DATE TIMESTAMP_NTZ(9) NOT NULL,
	ETL_INSERTED_BY VARCHAR(100) NOT NULL,
	IS_CURRENT BOOLEAN NOT NULL,
	HASH_DIFF_KEY VARCHAR(40)
);
