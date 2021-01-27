/*CHANGE*/
CREATE TABLE GOOGLE.SAT_PROPERTY_SWIFT (
	PROPERTY_KEY                VARCHAR(40)
	,EFFECTIVE_TO_DATE          TIMESTAMP_NTZ(9) NOT NULL
	,ADDRESS_1                  VARCHAR(255) NOT NULL
	,ADDRESS_2                  VARCHAR(255)
	,CITY                       VARCHAR(255)
	,STATE_CODE                 VARCHAR(255)
	,ZIP                        NUMBER(38,0)
	,BEDROOMS                   NUMBER(38,0)
	,BATHROOMS                  NUMBER(38,0)
	,SQUARE_FOOTAGE             VARCHAR(255)
	,LOT_SIZE                   NUMBER(38,0)
	,YEAR_BUILT                 NUMBER(38,0)
	,POOL                       VARCHAR(255)
	,PROPERTY_TYPE              VARCHAR(255)
	,HOA_FEE                    NUMBER(38,0)
	,HOA_FREQUENCY              VARCHAR(255)
	,OCCUPANCY_V_O              VARCHAR(255)
	,LEASE_END_DATE             VARCHAR(255)
	,RENT_MONTHLY_IN_PLACE      NUMBER(38,0)
	,SELLING_REASON             VARCHAR(255)
	,SELLING_GOAL               VARCHAR(255)
	,ASKING_PRICE               NUMBER(38,0)
	,HOME_CONDITION             VARCHAR(255)
	,ROOF_AGE                   NUMBER(38,0)
	,HVAC_AGE                   NUMBER(38,0)
	,SEWAGE                     VARCHAR(255)
	,COMMENTS                   VARCHAR(255)
	,PICTURES_LINK              VARCHAR(255)
	,SELLER_NAME_1              VARCHAR(255)
	,SELLER_EMAIL_1             VARCHAR(255)
	,SELLER_PHONE_1             VARCHAR(255)
	,SELLER_NAME_2              VARCHAR(255)
	,SELLER_EMAIL_2             VARCHAR(255)
	,SELLER_PHONE_2             VARCHAR(255)
	,AGENT_NAME                 VARCHAR(255)
	,AGENT_EMAIL                VARCHAR(255)
	,AGENT_PHONE                VARCHAR(255)
	,EXTERNAL_ID_1              VARCHAR(255)
	,EXTERNAL_ID_2              VARCHAR(255)
	,EXTERNAL_ID_3              VARCHAR(255)
	,KL_SOURCE_NAME             VARCHAR(255)
	,FUTURE_USE_1               VARCHAR(255)
	,FUTURE_USE_2               VARCHAR(255)
	,FUTURE_USE_3               VARCHAR(255)
	,SELLER_OR_BUYING           VARCHAR(255)
	,BUYING_LOCATION            VARCHAR(255)
	,BUYING_MORTGAGE_YES_NO     VARCHAR(255)
	,RESULT                     VARCHAR(255)
	,NET_OFFER                  NUMBER(38,0)
	,REJECT_REASON              VARCHAR(255)
	,SOURCE_NAME                VARCHAR(50)
	,ETL_TASK_KEY               NUMBER(38,0) NOT NULL
	,ETL_INSERTED_DATE          TIMESTAMP_NTZ(9) NOT NULL
	,ETL_INSERTED_BY            VARCHAR(100) NOT NULL
	,IS_CURRENT                 BOOLEAN NOT NULL
	,HASH_DIFF_KEY              VARCHAR(40)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS GOOGLE.SAT_PROPERTY_SWIFT
;