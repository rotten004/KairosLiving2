/*CHANGE*/ 
CREATE OR REPLACE TABLE SALESFORCE.YARDI_ROOMMATE (
    TABLE_KEY                                       VARCHAR(50)     NOT NULL 
    ,Id                                             VARCHAR
    ,CreatedDate                                    TIMESTAMP_NTZ(9)
    ,CreatedById                                    VARCHAR
    ,Email__c                                       VARCHAR
    ,First_Name__c                                  VARCHAR
    ,LastModifedById                                VARCHAR
    ,LastModifiedDate                               TIMESTAMP_NTZ(9)
    ,LastReferencedDate                             TIMESTAMP_NTZ(9)
    ,LastViewedDate                                 TIMESTAMP_NTZ(9)
    ,Last_Name__c                                   VARCHAR
    ,Lessee__c                                      VARCHAR
    ,Name                                           VARCHAR
    ,Occupant_Type__c                               VARCHAR
    ,OwnerId                                        VARCHAR
    ,Phone_Number__c                                NUMBER(15,0)
    ,Relationship__c                                VARCHAR
    ,YardiProspect_ID__c                            VARCHAR
    ,Yardi_Roommate_ID__c                           VARCHAR

	,ETL_INSERTED_DATE                              TIMESTAMP_NTZ(9)    NOT NULL 
	,ETL_INSERTED_BY                                VARCHAR(100)        NOT NULL 
	,IS_CURRENT                                     BOOLEAN             NOT NULL 
	,ETL_TASK_KEY                                   NUMBER(38,0)        NOT NULL 
	,HASH_DIFF_KEY                                  VARCHAR(40)         NOT NULL 
    ,CONSTRAINT PK_SALESFORCE_YARDI_ROOMMATE        PRIMARY KEY(TABLE_KEY) 
    ,CONSTRAINT UK_SALESFORCE_YARDI_ROOMMATE        UNIQUE(Email__c, ETL_INSERTED_DATE)
); 

 /*ROLLBACK*/ 
DROP TABLE IF EXISTS SALESFORCE.YARDI_ROOMMATE;