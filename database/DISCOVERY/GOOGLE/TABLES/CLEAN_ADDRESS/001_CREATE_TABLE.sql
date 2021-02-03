/*CHANGE*/
CREATE OR REPLACE TABLE google.clean_address (
	 table_key                  VARCHAR(40) NOT NULL
	,place_id                   VARCHAR(255) NOT NULL
	,original_address_id        VARCHAR(255) NOT NULL
    ,formatted_address_id       VARCHAR(255) NOT NULL
	,formatted_address          VARCHAR(255)
	,street_number              VARCHAR(255)
	,street_name                VARCHAR(255)
	,city                       VARCHAR(255)
	,state_code                 VARCHAR(255)
	,zip                        NUMBER(38,0)
	,county                     VARCHAR(255)
	,longitude                  VARCHAR(255)
	,latitude                   VARCHAR(255)
	,etl_inserted_date          TIMESTAMP_NTZ(9) NOT NULL
	,etl_inserted_by            VARCHAR(100) NOT NULL
	,is_processed               BOOLEAN
    ,hash_diff_key              VARCHAR(40) NOT NULL
	,etl_task_key               NUMBER(38,0) NOT NULL
  
    ,CONSTRAINT pk_clean_address PRIMARY KEY (table_key)
    ,CONSTRAINT ak1_clean_address UNIQUE (original_address_id)
);

/*ROLLBACK*/
CREATE OR REPLACE TABLE GOOGLE.CLEAN_ADDRESS (
	TABLE_KEY                   VARCHAR(40)
	,PLACE_ID                   VARCHAR(255) NOT NULL
	,ORIGINAL_ADDRESS           VARCHAR(255)
	,FORMATTED_ADDRESS          VARCHAR(255)
	,STREET_NUMBER              VARCHAR(255)
	,STREET_NAME                VARCHAR(255)
	,CITY                       VARCHAR(255)
	,STATE_CODE                 VARCHAR(255)
	,ZIP                        NUMBER(38,0)
	,COUNTY                     VARCHAR(255)
	,LONGITUDE                  VARCHAR(255)
	,LATITUDE                   VARCHAR(255)
	,DIRTY_ADDRESS_FILENAME     VARCHAR(255)
	,ETL_TASK_KEY               NUMBER(38,0) NOT NULL
	,ETL_INSERTED_DATE          TIMESTAMP_NTZ(9) NOT NULL
	,ETL_INSERTED_BY            VARCHAR(100) NOT NULL
	,IS_CURRENT                 BOOLEAN NOT NULL
	,IS_PROCESSED               BOOLEAN
    ,HASH_DIFF_KEY              VARCHAR(40) NOT NULL
);