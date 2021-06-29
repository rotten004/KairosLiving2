/*CHANGE*/
CREATE OR REPLACE TABLE ONE_OFF.GOOGLE_RETARGETING (
    TABLE_KEY                   VARCHAR(40) NOT NULL 
    ,ADDRESS_FULL_ID            VARCHAR(255) NOT NULL 
	,ADDRESS_1                  VARCHAR(255) NOT NULL
	,ADDRESS_2                  VARCHAR(255)
	,CITY                       VARCHAR(255)
	,STATE_CODE                 VARCHAR(255)
	,ZIP                        VARCHAR(15)
	,AGENT_EMAIL                VARCHAR
    ,AGENT_NAME                 VARCHAR
	,AGENT_PHONE                VARCHAR
	,ASKING_PRICE               NUMERIC(38,0)
	,BATHROOMS                  NUMBER(4,1) 
    ,BEDROOMS                   NUMBER(38,0)
	,BUYING_LOCATION            VARCHAR
	,BUYING_MORTGAGE            BOOLEAN
	,COMMENTS                   VARCHAR
	,EXTERNAL_ID_1              VARCHAR
	,EXTERNAL_ID_2              VARCHAR
	,EXTERNAL_ID_3              VARCHAR
	,HAS_POOL                   BOOLEAN
	,HOA_FEE                    NUMBER(38,0)
	,HOA_FREQUENCY              VARCHAR
	,HOME_CONDITION             VARCHAR
	,HVAC_AGE                   NUMBER(38,0)
	,LEASE_END_DATE             DATE 
	,LOT_SIZE                   NUMBER(38,0)
	,NET_OFFER                  NUMBER(38,0)
	,OCCUPANCY_V_O              VARCHAR
	,PICTURES_LINK              VARCHAR(500)
	,PROPERTY_TYPE              VARCHAR
	,REJECT_REASON              VARCHAR
	,RENT_MONTHLY_IN_PLACE      NUMBER(38,0)
	,RESULT                     VARCHAR
	,ROOF_AGE                   NUMBER(38,0)
	,SELLER_EMAIL_1             VARCHAR
	,SELLER_NAME_1              VARCHAR
	,SELLER_PHONE_1             VARCHAR
	,SELLER_EMAIL_2             VARCHAR
	,SELLER_NAME_2              VARCHAR
	,SELLER_PHONE_2             VARCHAR
	,SELLING_GOAL               VARCHAR
	,SELLING_OR_BUYING          VARCHAR
	,SELLING_REASON             VARCHAR
	,SEWAGE                     VARCHAR
  	,SQUARE_FOOTAGE             NUMBER(38,0)
	,YEAR_BUILT                 NUMBER(38,0)
	,FUTURE_USE_1               VARCHAR
	,FUTURE_USE_2               VARCHAR
	,FUTURE_USE_3               VARCHAR
	,SOURCE_NAME                VARCHAR
	,ETL_INSERTED_DATE          TIMESTAMP_NTZ(9) NOT NULL
	,ETL_INSERTED_BY            VARCHAR(100) NOT NULL
	,IS_CURRENT                 BOOLEAN NOT NULL
	,ETL_TASK_KEY               NUMBER(38,0) NOT NULL
    ,HASH_DIFF_KEY              VARCHAR(40) NOT NULL
    ,CONSTRAINT PK_ONE_OFF_GOOGLE_RETARGETING PRIMARY KEY(TABLE_KEY) 
    ,CONSTRAINT UK_ONE_OFF_GOOGLE_RETARGETING UNIQUE(ADDRESS_FULL_ID, ETL_INSERTED_DATE) 
);

/*ROLLBACK*/
SELECT 1;