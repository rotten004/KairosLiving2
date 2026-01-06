/*CHANGE*/ 
CREATE OR REPLACE TABLE STAGE.SALESFORCE_YARDI_PROSPECTS (
     Id                             VARCHAR(50)         NOT NULL 
    ,Email__c                       VARCHAR          NOT NULL 
    ,Application_Date__c            TIMESTAMP_NTZ(9) 
    ,Approval_Date__c               TIMESTAMP_NTZ(9)
    ,Canceled_Date__c               TIMESTAMP_NTZ(9)
    ,Cell_Phone__c                  NUMBER(15,0)
    ,CreatedById                    VARCHAR
    ,CreatedDate                    TIMESTAMP_NTZ(9)
    ,Denied_Date__c                 TIMESTAMP_NTZ(9)
    ,Guest_Card_Status__c           VARCHAR
    ,Home_Phone__c                  NUMBER(15,0)
    ,IsDeleted                      BOOLEAN
    ,Is_Primary_Applicant__c        BOOLEAN
    ,LastActivityDate               TIMESTAMP_NTZ(9)
    ,LastModifiedDate               TIMESTAMP_NTZ(9)
    ,LastModifiedById               VARCHAR
    ,LastReferencedDate             TIMESTAMP_NTZ(9)
    ,LastViewedDate                 TIMESTAMP_NTZ(9)
    ,Last_Yardi_Contact_Note__c     VARCHAR
    ,Lead__c                        VARCHAR
    ,Name                           VARCHAR
    ,Other_Phone__c                 NUMBER(15,0)
    ,OwnerId                        VARCHAR
    ,Selected_Property_Address__c   VARCHAR 
    ,Selected_Property_Code__c      VARCHAR
    ,SystemModstamp                 TIMESTAMP_NTZ(9)
    ,Yardi_Property__c              VARCHAR
    ,Yardi_Prospect_Code__c         VARCHAR
    ,Yardi_Prospect_URL__c          VARCHAR
    ,Prospect_Name__c               VARCHAR
    -- Begin New Fields
    ,Findigs_Applicant_Email__c            VARCHAR
    ,Findigs_Applicant_Phone_Number__c     VARCHAR
    ,Findigs_Applicant_Status__c           VARCHAR
    ,Findigs_Application_Link__c           VARCHAR
    ,Findigs_Group_Status__c               VARCHAR
    ,Findigs_Group_Submitted_At__c        TIMESTAMP_NTZ(9)
    ,Findigs_Group_Workflow_Status__c      VARCHAR
    ,Findigs_Group_Workflow_Status_At__c  TIMESTAMP_NTZ(9)
    ,Findigs_Group_Review_URL__c          VARCHAR
    -- End New Fields
	,ETL_INSERTED_DATE              TIMESTAMP_NTZ(9)    NOT NULL 
	,ETL_INSERTED_BY                VARCHAR(100)        NOT NULL 
	,IS_CURRENT                     BOOLEAN             NOT NULL 
	,ETL_TASK_KEY                   NUMBER(38,0)        NOT NULL 
); 

 /*ROLLBACK*/ 
DROP TABLE IF EXISTS STAGE.SALESFORCE_YARDI_PROSPECTS;