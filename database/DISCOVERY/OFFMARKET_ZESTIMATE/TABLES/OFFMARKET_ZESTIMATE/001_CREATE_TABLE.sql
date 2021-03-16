/*CHANGE*/
CREATE OR REPLACE TABLE OFFMARKET_ZESTIMATE.OFFMARKET_ZESTIMATE (
    TABLE_KEY               VARCHAR(40)			NOT NULL
   	,ADDRESS_FULL_ID 		VARCHAR(255) 		NOT NULL
    ,AIRPORT_NOISE          VARCHAR
    ,COLLATERAL_ANALYTICS   NUMBER(38,0)
    ,CORE_LOGIC             NUMBER(38,0)
    ,FEMA_ZONE              VARCHAR
    ,FLOOD_FACTOR_SCORE     NUMBER(38,0)
    ,LOCAL_NOISE            VARCHAR
    ,OFFMARKET_ZESTIMATE    NUMBER(38,0)
    ,QUANTARIUM             NUMBER(38,0)
    ,REALTOR_URL            VARCHAR
    ,SCORE_TEXT             VARCHAR  
    ,TOTAL_SCORE            NUMBER(38,0)
    ,TRAFFIC_NOISE          VARCHAR
    ,TRANSIT_SCORE          NUMBER(38,0)
    ,WALK_SCORE             NUMBER(38,0)
	,ETL_INSERTED_DATE      TIMESTAMP_NTZ(9) 	NOT NULL
	,ETL_INSERTED_BY        VARCHAR(100) 		NOT NULL
	,IS_CURRENT             BOOLEAN				NOT NULL
	,ETL_TASK_KEY           NUMBER(38,0) 		NOT NULL
	,HASH_DIFF_KEY          VARCHAR(40)			NOT NULL
	,CONSTRAINT PK_OFFMARKET_ZESTIMATE PRIMARY KEY (TABLE_KEY)
	,CONSTRAINT AK_OFFMARKET_ZESTIMATE UNIQUE (ADDRESS_FULL_ID, ETL_INSERTED_DATE)
);

/*ROLLBACK*/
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