/*CHANGE*/ 
CREATE OR REPLACE TABLE SALESFORCE.YARDI_PROPERTY (
     TABLE_KEY                  VARCHAR(50)         NOT NULL 
    ,Id                         VARCHAR(50)         NOT NULL 
    ,Property_Key               VARCHAR             NOT NULL 
  
    ,Acquisition_Date           TIMESTAMP_NTZ(9)
    ,Active_Leads               NUMBER(18,0)
    ,Active_Yardi_Guest_Cards   NUMBER(18,0)
    ,Address                    VARCHAR
    ,Bathrooms                  NUMBER(4,1)
    ,Bedrooms                   NUMBER(4,0)
    ,City                       VARCHAR
    ,CreatedById                VARCHAR
    ,CreatedDate                TIMESTAMP_NTZ(9)
    ,Homes                      VARCHAR(50)
    ,IsDeleted                  BOOLEAN
    ,LastActivityDate           TIMESTAMP_NTZ(9)
    ,LastModifiedDate           TIMESTAMP_NTZ(9)
    ,LastModifiedById           VARCHAR
    ,LastReferencedDate         TIMESTAMP_NTZ(9)
    ,LastViewedDate             TIMESTAMP_NTZ(9)
    ,Market_MSA                 VARCHAR
    ,Name                       VARCHAR
    ,OwnerId                    VARCHAR
    ,Square_feet                NUMBER(38,0)
    ,State                      VARCHAR
    ,SystemModstamp             TIMESTAMP_NTZ(9)
    ,Type                       VARCHAR
    ,Yardi_Master_Status        VARCHAR
    ,Yardi_Property_Code        VARCHAR
    ,Yardi_Property_Status      VARCHAR
    ,Zip                        VARCHAR(15)
  
	,ETL_INSERTED_DATE          TIMESTAMP_NTZ(9)    NOT NULL 
	,ETL_INSERTED_BY            VARCHAR(100)        NOT NULL 
	,IS_CURRENT                 BOOLEAN             NOT NULL 
	,ETL_TASK_KEY               NUMBER(38,0)        NOT NULL 
	,HASH_DIFF_KEY              VARCHAR(40)         NOT NULL 
    ,CONSTRAINT PK_SALESFORCE_YARDI_PROPERTY PRIMARY KEY(TABLE_KEY) 
    ,CONSTRAINT UK_SALESFORCE_YARDI_PROPERTY UNIQUE(PROPERTY_KEY, ETL_INSERTED_DATE)
);

 /*ROLLBACK*/ 
DROP TABLE IF EXISTS SALESFORCE.YARDI_PROPERTY;