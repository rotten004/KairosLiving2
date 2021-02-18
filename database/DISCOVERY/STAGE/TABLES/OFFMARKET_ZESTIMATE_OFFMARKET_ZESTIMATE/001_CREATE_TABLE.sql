/*CHANGE*/
CREATE OR REPLACE TABLE stage.offmarket_zestimate_offmarket_zestimate (
	 address_full 			VARCHAR(255) 		NOT NULL
	,offmarket_zestimate    NUMBER(38,0)
	,etl_inserted_date      TIMESTAMP_NTZ(9) 	NOT NULL
	,etl_inserted_by        VARCHAR(100) 		NOT NULL
	,is_current             BOOLEAN				NOT NULL
	,etl_task_key           NUMBER(38,0) 		NOT NULL
);

/*ROLLBACK*/
CREATE OR REPLACE TABLE stage.offmarket_zestimate_offmarket_zestimate (
	 address 			VARCHAR(255) 		NOT NULL
	,offmarket_zestimate    NUMBER(38,0)
	,etl_inserted_date      TIMESTAMP_NTZ(9) 	NOT NULL
	,etl_inserted_by        VARCHAR(100) 		NOT NULL
	,is_current             BOOLEAN				NOT NULL
	,etl_task_key           NUMBER(38,0) 		NOT NULL
);
