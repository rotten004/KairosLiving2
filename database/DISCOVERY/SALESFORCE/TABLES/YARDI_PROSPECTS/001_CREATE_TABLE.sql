/*CHANGE*/ 
CREATE OR REPLACE TABLE SALESFORCE.YARDI_PROSPECTS (
     TABLE_KEY                      VARCHAR(50)         NOT NULL 
    ,Id                             VARCHAR(50)         NOT NULL 
    ,Prospect_Key                   VARCHAR             NOT NULL 
    ,Application_Date               TIMESTAMP_NTZ(9) 
    ,Approval_Date                  TIMESTAMP_NTZ(9)
    ,Canceled_Date                  TIMESTAMP_NTZ(9)
    ,Cell_Phone                     NUMBER(15,0)
    ,CreatedById                    VARCHAR
    ,CreatedDate                    TIMESTAMP_NTZ(9)
    ,Denied_Date                    TIMESTAMP_NTZ(9)
    ,Guest_Card_Status              VARCHAR
    ,Email                          VARCHAR
    ,Home_Phone                     NUMBER(15,0)
    ,IsDeleted                      BOOLEAN
    ,Is_Primary_Applicant           BOOLEAN
    ,LastActivityDate               TIMESTAMP_NTZ(9)
    ,LastModifiedDate               TIMESTAMP_NTZ(9)
    ,LastModifiedById               VARCHAR
    ,LastReferencedDate             TIMESTAMP_NTZ(9)
    ,LastViewedDate                 TIMESTAMP_NTZ(9)
    ,Last_Yardi_Contact_Note        VARCHAR
    ,Lead                           VARCHAR
    ,Name                           VARCHAR
    ,Other_Phone                    NUMBER(15,0)
    ,OwnerId                        VARCHAR
    ,Selected_Property_Address      VARCHAR 
    ,Selected_Property_Code         VARCHAR
    ,SystemModstamp                 TIMESTAMP_NTZ(9)
    ,Yardi_Property                 VARCHAR
    ,Yardi_Prospect_Code            VARCHAR
	,ETL_INSERTED_DATE              TIMESTAMP_NTZ(9)    NOT NULL 
	,ETL_INSERTED_BY                VARCHAR(100)        NOT NULL 
	,IS_CURRENT                     BOOLEAN             NOT NULL 
	,ETL_TASK_KEY                   NUMBER(38,0)        NOT NULL 
	,HASH_DIFF_KEY                  VARCHAR(40)         NOT NULL 
    ,CONSTRAINT PK_SALESFORCE_YARDI_PROSPECT PRIMARY KEY(TABLE_KEY) 
    ,CONSTRAINT UK_SALESFORCE_YARDI_PROSPECT UNIQUE(PROSPECT_KEY, ETL_INSERTED_DATE)
); 

 /*ROLLBACK*/ 
DROP TABLE IF EXISTS SALESFORCE.YARDI_PROSPECTS;