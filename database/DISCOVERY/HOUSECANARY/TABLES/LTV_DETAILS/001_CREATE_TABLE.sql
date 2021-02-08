/*CHANGE*/
CREATE OR REPLACE TABLE HOUSECANARY.LTV_DETAILS (
	TABLE_KEY                                           VARCHAR(40) NOT NULL 
	,ADDRESS_FULL                                       VARCHAR(255) NOT NULL
	,AS_OF_MONTH                                        VARCHAR(12)
	,FSD                                                NUMBER(18,4)
	,IN_DEFAULT                                         BOOLEAN
	,LAST_DEFAULT_DATE                                  DATE
	,LTV_LWR                                            NUMBER(18,4)
	,LTV_MEAN                                           NUMBER(18,4)
	,LTV_UPR                                            NUMBER(18,4)
	,PROPERTY_VALUE_LWR                                 NUMBER(38,0)
	,PROPERTY_VALUE_MEAN                                NUMBER(38,0)
	,PROPERTY_VALUE_UPR                                 NUMBER(38,0)
	,TOTAL_EQUITY_LWR                                   NUMBER(38,0)
	,TOTAL_EQUITY_MEAN                                  NUMBER(38,0)
	,TOTAL_EQUITY_UPR                                   NUMBER(38,0)
	,TOTAL_LIEN                                         NUMBER(38,0)
	,TOTAL_MONTHLY_PAYMENTS                             NUMBER(38,0)
	,TOTAL_NOTICE_IDS                                   VARIANT 
    ,CURRENT_LIENS_INFO                                 VARIANT 
	,ETL_INSERTED_DATE                                  TIMESTAMP_NTZ(9) NOT NULL
	,ETL_INSERTED_BY                                    VARCHAR(100) NOT NULL
	,IS_CURRENT                                         BOOLEAN NOT NULL
  	,ETL_TASK_KEY                                       NUMBER(38,0) NOT NULL
	,HASH_DIFF_KEY                                      VARCHAR(40)
    ,CONSTRAINT PK_LTV_DETAILS PRIMARY KEY(TABLE_KEY, ETL_INSERTED_DATE)
    ,CONSTRAINT UK_LTV_DETAILS UNIQUE(ADDRESS_FULL, ETL_INSERTED_DATE)
);

/*ROLLBACK*/
CREATE OR REPLACE TABLE HOUSECANARY.LTV_DETAILS (
	TABLE_KEY                                           VARCHAR(40)
	,ADDRESS_FULL                                       VARCHAR(255) NOT NULL
	,AS_OF_MONTH                                        VARCHAR(12)
	,FSD                                                NUMBER(18,4)
	,IN_DEFAULT                                         BOOLEAN
	,LAST_DEFAULT_DATE                                  DATE
	,LTV_LWR                                            NUMBER(18,4)
	,LTV_MEAN                                           NUMBER(18,4)
	,LTV_UPR                                            NUMBER(18,4)
	,PROPERTY_VALUE_LWR                                 NUMBER(38,0)
	,PROPERTY_VALUE_MEAN                                NUMBER(38,0)
	,PROPERTY_VALUE_UPR                                 NUMBER(38,0)
	,TOTAL_EQUITY_LWR                                   NUMBER(38,0)
	,TOTAL_EQUITY_MEAN                                  NUMBER(38,0)
	,TOTAL_EQUITY_UPR                                   NUMBER(38,0)
	,TOTAL_LIEN                                         NUMBER(38,0)
	,TOTAL_MONTHLY_PAYMENTS                             NUMBER(38,0)
	,TOTAL_NOTICE_IDS                                   VARCHAR(255)
	,CURRENT_LIENS_ARM_CHANGE_DATE                      DATE
	,CURRENT_LIENS_ARM_INDEX                            VARCHAR(255)
	,CURRENT_LIENS_DUE_DATE                             DATE
	,CURRENT_LIENS_GRANTEE_1                            VARCHAR(255)
	,CURRENT_LIENS_GRANTEE_1_FORENAMES                  VARCHAR(255)
	,CURRENT_LIENS_GRANTEE_2                            VARCHAR(255)
	,CURRENT_LIENS_GRANTEE_2_FORENAMES                  VARCHAR(255)
	,CURRENT_LIENS_GRANTOR_1                            VARCHAR(255)
	,CURRENT_LIENS_GRANTOR_2                            VARCHAR(255)
	,CURRENT_LIENS_HELOC                                BOOLEAN
	,CURRENT_LIENS_INTEREST_RATE                        NUMBER(18,4)
	,CURRENT_LIENS_IS_ARM                               BOOLEAN
	,CURRENT_LIENS_LENDER_TYPE                          VARCHAR(255)
	,CURRENT_LIENS_LIEN_AMOUNT                          NUMBER(38,0)
	,CURRENT_LIENS_LIEN_LENGTH_MONTHS                   NUMBER(38,0)
	,CURRENT_LIENS_LIEN_MONTHS_COMPLETED_AS_OF_DATE     NUMBER(38,0)
	,CURRENT_LIENS_LIEN_TYPE                            VARCHAR(255)
	,CURRENT_LIENS_MONTHLY_PAYMENT                      NUMBER(38,0)
	,CURRENT_LIENS_NOTICE_IDS                           VARCHAR(255)
	,CURRENT_LIENS_OUTSTANDING_PRINCIPAL                NUMBER(38,0)
	,CURRENT_LIENS_PRINCIPAL_PAID_AS_OF_DATE            NUMBER(38,0)
	,CURRENT_LIENS_RECORD_DATE                          DATE NOT NULL
	,CURRENT_LIENS_STAND_ALONE_REFI                     BOOLEAN
	,ETL_TASK_KEY                                       NUMBER(38,0) NOT NULL
	,ETL_INSERTED_DATE                                  TIMESTAMP_NTZ(9) NOT NULL
	,ETL_INSERTED_BY                                    VARCHAR(100) NOT NULL
	,IS_CURRENT                                         BOOLEAN NOT NULL
	,HASH_DIFF_KEY                                      VARCHAR(40)
);
