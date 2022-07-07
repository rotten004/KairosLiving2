/*CHANGE*/ 
 
CREATE OR REPLACE TABLE SALESFORCE.CASE (
    TABLE_KEY              VARCHAR(50) NOT NULL
    ,Id                    VARCHAR(18)
    ,IsDeleted                    BOOLEAN
--    ,MasterRecordId                    VARCHAR(18)
    ,CaseNumber                    VARCHAR(30)
    ,ContactId                    VARCHAR(18)
    ,AccountId                    VARCHAR(18)
    ,SourceId                    VARCHAR(18)
    ,ParentId                    VARCHAR(18)
    ,SuppliedName                    VARCHAR(80)
    ,SuppliedEmail                    VARCHAR(80)
    ,SuppliedPhone                    VARCHAR(40)
    ,SuppliedCompany                    VARCHAR(80)
    ,Type                    VARCHAR(255)
    ,Status                    VARCHAR(255)
    ,Reason                    VARCHAR(255)
    ,Origin                    VARCHAR(255)
    ,Language                    VARCHAR(40)
    ,Subject                    VARCHAR(255)
    ,Priority                    VARCHAR(255)
    ,Description                    VARCHAR(32000)
    ,IsClosed                    BOOLEAN
    ,ClosedDate                    DATE
    ,IsEscalated                    BOOLEAN
    ,OwnerId                    VARCHAR(18)
    ,CreatedDate                    DATE
    ,CreatedById                    VARCHAR(18)
    ,LastModifiedDate                    DATE
    ,LastModifiedById                    VARCHAR(18)
    ,SystemModstamp                    DATE
    ,ContactPhone                    VARCHAR(40)
    ,ContactMobile                    VARCHAR(40)
    ,ContactEmail                    VARCHAR(80)
    ,ContactFax                    VARCHAR(40)
    ,Comments                    VARCHAR(4000)
    ,LastViewedDate                    DATE
    ,LastReferencedDate                    DATE
    ,Opportunity__c                    VARCHAR(18)
    ,Case_formula__c                    VARCHAR(1300)
    ,ETL_INSERTED_DATE                    TIMESTAMP_NTZ(9) NOT NULL 
    ,ETL_INSERTED_BY                      VARCHAR(100) NOT NULL 
    ,IS_CURRENT                           BOOLEAN NOT NULL 
    ,ETL_TASK_KEY                         NUMBER(38,0) NOT NULL 
    ,HASH_DIFF_KEY                        VARCHAR(40) NOT NULL 
    ,CONSTRAINT PK_SALESFORCE_CASE  PRIMARY KEY(TABLE_KEY)
    ,CONSTRAINT AK1_SALESFORCE_CASE  UNIQUE(ID, ETL_INSERTED_DATE))
; 

 /*ROLLBACK*/ 
DROP TABLE IF EXISTS SALESFORCE.CASE;