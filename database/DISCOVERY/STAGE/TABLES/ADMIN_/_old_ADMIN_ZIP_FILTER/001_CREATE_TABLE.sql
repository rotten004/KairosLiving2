/*CHANGE*/
CREATE OR REPLACE TABLE stage.admin_zip_filter (
	 zip                    VARCHAR(10) NOT NULL
	,etl_task_key           NUMBER(38,0) NOT NULL
	,etl_inserted_date      TIMESTAMP_NTZ(9) NOT NULL
	,etl_inserted_by        VARCHAR(100) NOT NULL
	,is_current             BOOLEAN NOT NULL
);

/*ROLLBACK*/
DROP TABLE IF EXISTS stage.admin_zip_filter
;
