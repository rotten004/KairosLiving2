/*CHANGE*/ 
CREATE OR REPLACE TABLE SALESFORCE.YARDI_PROPERTY (
     TABLE_KEY                      VARCHAR(50)         NOT NULL 
    ,Id                             VARCHAR(50)         NOT NULL 
    ,Formatted_Address_ID           VARCHAR(255)        NOT NULL 
    ,Acquisition_Date__c            TIMESTAMP_NTZ(9)
    ,Active_Leads__c                NUMBER(18,0)
    ,Active_Yardi_Guest_Cards__c    NUMBER(18,0)
    ,Address__c                     VARCHAR
    ,Bathroom__c                    NUMBER(4,1)
    ,Bedrooms__c                    NUMBER(4,0)
    ,City__c                        VARCHAR
    ,CreatedById                    VARCHAR
    ,CreatedDate                    TIMESTAMP_NTZ(9)
    ,Homes__c                       VARCHAR(50)
    ,IsDeleted                      BOOLEAN
    ,LastActivityDate               TIMESTAMP_NTZ(9)
    ,LastModifiedDate               TIMESTAMP_NTZ(9)
    ,LastModifiedById               VARCHAR
    ,LastReferencedDate             TIMESTAMP_NTZ(9)
    ,LastViewedDate                 TIMESTAMP_NTZ(9)
    ,Market_MSA__c                  VARCHAR
    ,Name                           VARCHAR
    ,OwnerId                        VARCHAR
    ,Square_feet__c                 NUMBER(38,0)
    ,State__c                       VARCHAR
    ,SystemModstamp                 TIMESTAMP_NTZ(9)
    ,Type__c                        VARCHAR
    ,Yardi_Master_Status__c         VARCHAR
    ,Yardi_Property_Code__c         VARCHAR
    ,Yardi_Property_Status__c       VARCHAR
    ,Zip__c                         VARCHAR(15)
    ,Yardi_Property_URL__c          VARCHAR
    ,Days_On_Market__c              NUMBER(18,0)
    ,Rent_Ready_Date__c             TIMESTAMP_NTZ(9)
    ,Rently_ID__c                   NUMBER(38,0)
    ,Rently_Marketing_Link__c       VARCHAR
    ,YardiGeoloc__Latitude__s       VARCHAR
    ,YardiGeoloc__Longitude__s      VARCHAR
	,ETL_INSERTED_DATE              TIMESTAMP_NTZ(9)    NOT NULL 
	,ETL_INSERTED_BY                VARCHAR(100)        NOT NULL 
	,IS_CURRENT                     BOOLEAN             NOT NULL 
	,ETL_TASK_KEY                   NUMBER(38,0)        NOT NULL 
	,HASH_DIFF_KEY                  VARCHAR(40)         NOT NULL 
    ,CONSTRAINT PK_SALESFORCE_YARDI_PROPERTY PRIMARY KEY(TABLE_KEY) 
    ,CONSTRAINT UK_SALESFORCE_YARDI_PROPERTY UNIQUE(Formatted_Address_ID, ETL_INSERTED_DATE)
);

 /*ROLLBACK*/ 
DROP TABLE IF EXISTS SALESFORCE.YARDI_PROPERTY;