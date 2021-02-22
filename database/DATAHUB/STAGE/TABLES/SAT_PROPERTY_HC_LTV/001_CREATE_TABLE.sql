/*CHANGE*/
CREATE OR REPLACE TABLE STAGE.SAT_PROPERTY_HC_LTV (
    FORMATTED_ADDRESS_ID            VARCHAR(255) NOT NULL 
    ,ORIGINAL_ADDRESS_ID            VARCHAR(255) NOT NULL 
    ,AS_OF_MONTH                    VARCHAR(12)
	,FSD                            NUMBER(18,4)
	,IN_DEFAULT                     BOOLEAN
	,LAST_DEFAULT_DATE              DATE
	,LTV_LWR                        NUMBER(18,4)
	,LTV_MEAN                       NUMBER(18,4)
	,LTV_UPR                        NUMBER(18,4)
	,PROPERTY_VALUE_LWR             NUMBER(38,0)
	,PROPERTY_VALUE_MEAN            NUMBER(38,0)
	,PROPERTY_VALUE_UPR             NUMBER(38,0)
	,TOTAL_EQUITY_LWR               NUMBER(38,0)
	,TOTAL_EQUITY_MEAN              NUMBER(38,0)
	,TOTAL_EQUITY_UPR               NUMBER(38,0)
	,TOTAL_LIEN                     NUMBER(38,0)
	,TOTAL_MONTHLY_PAYMENTS         NUMBER(38,0)
	,TOTAL_NOTICE_IDS               VARCHAR(255) 
    ,CURRENT_LIENS_INFO             VARIANT 
	,ETL_INSERTED_DATE              TIMESTAMP_NTZ(9) NOT NULL
	,ETL_INSERTED_BY                VARCHAR(100) NOT NULL
	,IS_CURRENT                     BOOLEAN NOT NULL
    ,ETL_TASK_KEY                   NUMBER(38,0) NOT NULL
);

/*ROLLBACK*/
CREATE OR REPLACE TABLE STAGE.SAT_PROPERTY_HC_LTV (
    FORMATTED_ADDRESS_ID            VARCHAR(255) NOT NULL 
    ,FORMATTED_ADDRESS              VARCHAR(255) NOT NULL
    ,ORIGINAL_ADDRESS_ID            VARCHAR(255) NOT NULL 
    ,AS_OF_MONTH                    VARCHAR(12)
	,FSD                            NUMBER(18,4)
	,IN_DEFAULT                     BOOLEAN
	,LAST_DEFAULT_DATE              DATE
	,LTV_LWR                        NUMBER(18,4)
	,LTV_MEAN                       NUMBER(18,4)
	,LTV_UPR                        NUMBER(18,4)
	,PROPERTY_VALUE_LWR             NUMBER(38,0)
	,PROPERTY_VALUE_MEAN            NUMBER(38,0)
	,PROPERTY_VALUE_UPR             NUMBER(38,0)
	,TOTAL_EQUITY_LWR               NUMBER(38,0)
	,TOTAL_EQUITY_MEAN              NUMBER(38,0)
	,TOTAL_EQUITY_UPR               NUMBER(38,0)
	,TOTAL_LIEN                     NUMBER(38,0)
	,TOTAL_MONTHLY_PAYMENTS         NUMBER(38,0)
	,TOTAL_NOTICE_IDS               VARCHAR(255) 
    ,CURRENT_LIENS_INFO             VARIANT 
	,ETL_INSERTED_DATE              TIMESTAMP_NTZ(9) NOT NULL
	,ETL_INSERTED_BY                VARCHAR(100) NOT NULL
	,IS_CURRENT                     BOOLEAN NOT NULL
    ,ETL_TASK_KEY                   NUMBER(38,0) NOT NULL
);