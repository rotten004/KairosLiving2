/*CHANGE*/
CREATE OR REPLACE TABLE ONE_OFF.WE_BUY_HOUSES (
    TABLE_KEY                   VARCHAR(40) NOT NULL 
    ,ADDRESS_FULL_ID            VARCHAR(255) NOT NULL 
	,ADDRESS_1                  VARCHAR(255) NOT NULL
	,ADDRESS_2                  VARCHAR(255)
	,CITY                       VARCHAR(50)
	,STATE_CODE                 VARCHAR(10)
	,ZIP                        VARCHAR(15)
	,AGENT_EMAIL                VARCHAR(255)
    ,AGENT_NAME                 VARCHAR(255)
	,AGENT_PHONE                VARCHAR(25)
	,ASKING_PRICE               NUMERIC(38,0)
	,BATHROOMS                  NUMBER(4,1) 
    ,BEDROOMS                   NUMBER(4,0)
	,BUYING_LOCATION            VARCHAR(255)
	,BUYING_MORTGAGE            BOOLEAN
	,COMMENTS                   VARCHAR(5000)
	,EXTERNAL_ID_1              VARCHAR(255)
	,EXTERNAL_ID_2              VARCHAR(255)
	,EXTERNAL_ID_3              VARCHAR(255)
	,HAS_POOL                   BOOLEAN
	,HOA_FEE                    NUMBER(38,0)
	,HOA_FREQUENCY              VARCHAR(255)
	,HOME_CONDITION             VARCHAR(255)
	,HVAC_AGE                   NUMBER(38,0)
	,LEASE_END_DATE             DATE 
	,LOT_SIZE                   NUMBER(38,0)
	,NET_OFFER                  NUMBER(38,0)
	,OCCUPANCY_V_O              VARCHAR(255)
	,PICTURES_LINK              VARCHAR(500)
	,PROPERTY_TYPE              VARCHAR(255)
	,REJECT_REASON              VARCHAR(5000)
	,RENT_MONTHLY_IN_PLACE      NUMBER(38,0)
	,RESULT                     VARCHAR
	,ROOF_AGE                   NUMBER(38,0)
	,SELLER_EMAIL_1             VARCHAR(255)
	,SELLER_NAME_1              VARCHAR(255)
	,SELLER_PHONE_1             VARCHAR(25)
	,SELLER_EMAIL_2             VARCHAR(255)
	,SELLER_NAME_2              VARCHAR(255)
	,SELLER_PHONE_2             VARCHAR(25)
	,SELLING_GOAL               VARCHAR(500)
	,SELLING_OR_BUYING          VARCHAR(255)
	,SELLING_REASON             VARCHAR(500)
	,SEWAGE                     VARCHAR(255)
  	,SQUARE_FOOTAGE             NUMBER(38,0)
	,YEAR_BUILT                 NUMBER(4,0)
	,FUTURE_USE_1               VARCHAR(255)
	,FUTURE_USE_2               VARCHAR(255)
	,FUTURE_USE_3               VARCHAR(255)
	,SOURCE_NAME                VARCHAR(50)
	,ETL_INSERTED_DATE          TIMESTAMP_NTZ(9) NOT NULL
	,ETL_INSERTED_BY            VARCHAR(100) NOT NULL
	,IS_CURRENT                 BOOLEAN NOT NULL
	,ETL_TASK_KEY               NUMBER(38,0) NOT NULL
    ,HASH_DIFF_KEY              VARCHAR(40) NOT NULL
    ,CONSTRAINT PK_ONE_OFF_WE_BUY_HOUSES PRIMARY KEY(TABLE_KEY) 
    ,CONSTRAINT UK_ONE_OFF_WE_BUY_HOUSES UNIQUE(ADDRESS_FULL_ID, ETL_INSERTED_DATE) 
);

/*ROLLBACK*/
SELECT 1;