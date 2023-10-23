/*CHANGE*/ 
 
 CREATE OR REPLACE TABLE SALESFORCE.HOMES_APPENDIX (
    TABLE_KEY                                           VARCHAR(50) NOT NULL
    ,Id                                                 VARCHAR(18)
    ,Address__c                                         VARCHAR(250)
    ,Amendments__c                                      VARCHAR(5000)
    ,Amdmts_Document_Upload_Time_Stamp__c               TIMESTAMP_NTZ(9)
    ,Document_Upload_Time_Stamp__c                      TIMESTAMP_NTZ(9)
    ,Final_Title_Document_Upload_Time_Stamp__c          TIMESTAMP_NTZ(9)
    ,Final_Title_Policy__c                              VARCHAR(5000)
    ,Home_Closing_Date__c                               DATE
    ,Home_Closing_Status__c                             VARCHAR(250)
    ,LastModifiedDate                                   DATE
    ,Name                                               VARCHAR(250)
    ,HUD__c                                             VARCHAR(5000)
    ,HUD_Document_Upload_Time_Stamp__c                  TIMESTAMP_NTZ(9)
    ,Opportunity_Closing_Date__c                        DATE
    ,Opportunity_Name__c                                VARCHAR(250)
    ,Opportunity_Stage__c                               VARCHAR(250)
    ,OwnerID                                            VARCHAR(250)
    ,PSA__c                                             VARCHAR(250)
    ,PSA_Document_Upload_Time_Stamp__c                  TIMESTAMP_NTZ(9)
    ,Recorded_Dee_Document_Upload_Time_Stamp__c         TIMESTAMP_NTZ(9)
    ,Recorded_Deed__c                                   VARCHAR(5000)
    ,State__c                                           VARCHAR(18)
    ,Surveys__c                                         VARCHAR(5000)
    ,Surveys_Document_Upload_Time_Stamp__c              TIMESTAMP_NTZ(9)
    ,Opp_Owner__c                                       VARCHAR(250)
    ,Transaction_Coordinator__c                         VARCHAR(250)
    ,Mark_Up__c                                         VARCHAR(250)
    ,Mark_Up_Upload_Timestamp__c                        VARCHAR(250)

    ,ETL_INSERTED_DATE                                  TIMESTAMP_NTZ(9) NOT NULL 
	,ETL_INSERTED_BY                                    VARCHAR(100) NOT NULL 
	,IS_CURRENT                                         BOOLEAN NOT NULL 
	,ETL_TASK_KEY                                       NUMBER(38,0) NOT NULL
    ,HASH_DIFF_KEY                        				VARCHAR(40) NOT NULL 
	,CONSTRAINT PK_SALESFORCE_Homes_Appendix__c  		PRIMARY KEY(TABLE_KEY)
	,CONSTRAINT AK1_SALESFORCE_Homes_Appendix__c  		UNIQUE(ID, ETL_INSERTED_DATE)

 );

/*ROLLBACK*/ 
DROP TABLE IF EXISTS SALESFORCE.HOMES_APPENDIX;