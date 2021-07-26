/*CHANGE*/
CREATE OR REPLACE TABLE stage.offmarket_zestimate_offmarket_zestimate (
    ADDRESS_FULL_ID		    VARCHAR(255) 		NOT NULL
    ,AIRPORT_NOISE          VARCHAR(255)
    ,COLLATERAL_ANALYTICS   NUMBER(38,0)
    ,CORE_LOGIC             NUMBER(38,0)
    ,FEMA_ZONE              VARCHAR(255)
    ,FLOOD_FACTOR_SCORE     NUMBER(38,0)
    ,LOCAL_NOISE            VARCHAR(255)
    ,OFFMARKET_ZESTIMATE    NUMBER(38,0)
    ,QUANTARIUM             NUMBER(38,0)
    ,REALTOR_URL            VARCHAR(500)
    ,SCORE_TEXT             VARCHAR(255)  
    ,TOTAL_SCORE            NUMBER(38,0)
    ,TRAFFIC_NOISE          VARCHAR(255)
    ,TRANSIT_SCORE          NUMBER(38,0)
    ,WALK_SCORE             NUMBER(38,0)
    ,ERROR_MESSAGE          VARCHAR(500) 
	,ETL_INSERTED_DATE      TIMESTAMP_NTZ(9) 	NOT NULL
	,ETL_INSERTED_BY        VARCHAR(100) 		NOT NULL
	,IS_CURRENT             BOOLEAN				NOT NULL
	,ETL_TASK_KEY           NUMBER(38,0) 		NOT NULL
);

/*ROLLBACK*/
CREATE OR REPLACE TABLE stage.offmarket_zestimate_offmarket_zestimate (
	 address_full 			VARCHAR(255) 		NOT NULL
	,offmarket_zestimate    NUMBER(38,0)
	,etl_inserted_date      TIMESTAMP_NTZ(9) 	NOT NULL
	,etl_inserted_by        VARCHAR(100) 		NOT NULL
	,is_current             BOOLEAN				NOT NULL
	,etl_task_key           NUMBER(38,0) 		NOT NULL
);