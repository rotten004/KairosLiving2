/*CHANGE*/
CREATE OR REPLACE TABLE raw_rently_etl.agent_details(
	 FullName           VARCHAR             NOT NULL 
    ,Email              VARCHAR
    ,Voice_Phone        VARCHAR
    ,Last_Sign_In_At    VARCHAR 
    ,Role               VARCHAR
    ,Market             VARCHAR
	,etl_inserted_date  TIMESTAMP_NTZ(9)    NOT NULL DEFAULT CURRENT_TIMESTAMP
    ,etl_inserted_by 	VARCHAR 			NOT NULL DEFAULT CURRENT_USER 
	,ETL_TASK_KEY       NUMBER(38,0)        NOT NULL
)
;

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_rently_etl.agent_details;