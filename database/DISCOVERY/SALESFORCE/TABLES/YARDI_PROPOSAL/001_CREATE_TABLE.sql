/*CHANGE*/ 
CREATE OR REPLACE TABLE SALESFORCE.YARDI_PROPOSAL (
    TABLE_KEY                                       VARCHAR(50)     NOT NULL 
    ,Id                                             VARCHAR(50)      NOT NULL 
    ,Addt_Monthly_Charges__c                        NUMBER(6,0)
    ,Concession__c                                  NUMBER(6,0)
    ,CreatedDate                                    TIMESTAMP_NTZ(9)
    ,CreatedById                                    VARCHAR
    ,Created_Date__c                                TIMESTAMP_NTZ(9)
    ,Effective_Date__c                              TIMESTAMP_NTZ(9)
    ,End_Date__c                                    TIMESTAMP_NTZ(9)
    ,LastModifedById                                VARCHAR
    ,LastModifiedDate                               TIMESTAMP_NTZ(9)
    ,LastReferencedDate                             TIMESTAMP_NTZ(9)
    ,LastViewedDate                                 TIMESTAMP_NTZ(9)
    ,Lease_Term_Months__c                           NUMBER(6,0)
    ,Monthly_Amenity_Fee__c                         NUMBER(6,0)
    ,Monthly_Rent__c                                NUMBER(6,0)
    ,Name                                           VARCHAR
    ,OwnerId                                        VARCHAR
    ,Start_Date__c                                  TIMESTAMP_NTZ(9)
    ,Status__c                                      VARCHAR
    ,Updated_Date__c                                TIMESTAMP_NTZ(9)
    ,YardiProspect_ID__c                            VARCHAR
    ,Yardi_Link__c                                  VARCHAR

	,ETL_INSERTED_DATE                              TIMESTAMP_NTZ(9)    NOT NULL 
	,ETL_INSERTED_BY                                VARCHAR(100)        NOT NULL 
	,IS_CURRENT                                     BOOLEAN             NOT NULL 
	,ETL_TASK_KEY                                   NUMBER(38,0)        NOT NULL 
	,HASH_DIFF_KEY                                  VARCHAR(40)         NOT NULL 
    ,CONSTRAINT PK_SALESFORCE_YARDI_PROPOSAL        PRIMARY KEY(TABLE_KEY) 
    ,CONSTRAINT UK_SALESFORCE_YARDI_PROPOSAL        UNIQUE(Yardi_Link__c, ETL_INSERTED_DATE)
); 

 /*ROLLBACK*/ 
DROP TABLE IF EXISTS SALESFORCE.YARDI_PROPOSAL;