/*CHANGE*/
CREATE OR REPLACE TABLE stage.hub_agent (
	 agent_key              VARCHAR(40)
    ,listing_office_name    VARCHAR(765)
    ,listing_agent_name     VARCHAR(765)
    ,listing_agent_phone    VARCHAR(765)
    ,listing_agent_email    VARCHAR(765)
	,etl_inserted_date      TIMESTAMP_NTZ(9) NOT NULL
	,etl_inserted_by        VARCHAR(100) NOT NULL
	,etl_task_key           NUMBER(38,0) NOT NULL
);

/*ROLLBACK*/
CREATE OR REPLACE TABLE STAGE.HUB_AGENT (
	AGENT_KEY           VARCHAR(40)
	,ETL_TASK_KEY       NUMBER(38,0) NOT NULL
	,ETL_INSERTED_DATE  TIMESTAMP_NTZ(9) NOT NULL
	,ETL_INSERTED_BY    VARCHAR(100) NOT NULL
);
