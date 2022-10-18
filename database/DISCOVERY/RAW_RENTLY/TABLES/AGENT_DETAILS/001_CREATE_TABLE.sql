/*CHANGE*/
CREATE OR REPLACE TABLE raw_rently.agent_details(
    Agent_Details_Key   VARCHAR             NOT NULL 
	,FullName           VARCHAR             NOT NULL 
    ,Email              VARCHAR
    ,Voice_Phone        NUMERIC(18,0)
    ,Last_Sign_In_At    TIMESTAMP_NTZ(9)
    ,Role               VARCHAR
    ,Market             VARCHAR
    ,etl_inserted_date  TIMESTAMP_NTZ(9)    NOT NULL
	,etl_inserted_by    VARCHAR(100)        NOT NULL
  	,etl_task_key       NUMBER(38,0)        NOT NULL
 	,hash_diff_key      VARCHAR(40)         NOT NULL

	,CONSTRAINT pk_agent_details PRIMARY KEY (agent_details_key)
	,CONSTRAINT uk_agent_details UNIQUE (FullName)
)
;

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_rently.agent_details;