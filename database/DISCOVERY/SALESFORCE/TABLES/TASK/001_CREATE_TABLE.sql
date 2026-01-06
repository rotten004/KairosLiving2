/*CHANGE*/ 
 
 CREATE OR REPLACE TABLE SALESFORCE.TASK (
	TABLE_KEY              			VARCHAR(50) NOT NULL
	,Id                              VARCHAR(18)
    ,WhoId                          VARCHAR(18)
    ,WhatId                         VARCHAR(18)
    ,WhoCount                       VARCHAR(255)
    ,WhatCount                      VARCHAR(255)
    ,Subject                        VARCHAR(255)
    ,ActivityDate                   DATE
    ,Status                         VARCHAR(255)
    ,Priority                       VARCHAR(20)
    ,IsHighPriority                 BOOLEAN
    ,OwnerId                        VARCHAR(18)
    ,Description                    VARCHAR(32000)
    ,IsDeleted                      BOOLEAN
    ,AccountId                      VARCHAR(18)
    ,IsClosed                       BOOLEAN
    ,CreatedDate                    TIMESTAMP_NTZ
    ,CreatedById                    VARCHAR(18)
    ,LastModifiedDate               TIMESTAMP_NTZ
    ,LastModifiedById               VARCHAR(18)
    ,SystemModstamp                 TIMESTAMP_NTZ
    ,IsArchived                     BOOLEAN
    ,CallDurationInSeconds          NUMBER(6,0)
    ,CallType                       VARCHAR(40)
    ,CallDisposition                VARCHAR(255)
    ,CallObject                     VARCHAR(255)
    ,ReminderDateTime               TIMESTAMP_NTZ
    ,IsReminderSet                  BOOLEAN
    ,TaskSubtype                    VARCHAR(40)
    ,CompletedDateTime              TIMESTAMP_NTZ
    ,Related_Deal_Stage__c          VARCHAR(255)
    ,Opportunity__c                 VARCHAR(18)
    ,Created_from_InContact__c      BOOLEAN
    ,Non_Relatable_emails__c        BOOLEAN
    ,Case__c                        VARCHAR(18)
    ,Opportunity_Record_Type__c     VARCHAR(1300)
    ,Opportunity_Stage_Name__c      VARCHAR(255)
    ,Case_Origin__c                 VARCHAR(1300)
    ,Type__c                        VARCHAR(255)
    ,Call_Attempt_Number__c         NUMBER(4,0)
    ,Call_Result__c                 VARCHAR(255)
    ,Rently_Subject__c              VARCHAR(255)
    ,Yardi_Property_Code__c         VARCHAR(255)
    ,Property_Id__c                 VARCHAR(255)
    ,Address__c                     VARCHAR(255)
    ,Inbound_Outbound__c            VARCHAR(255)
    ,Contact_Type__c                VARCHAR(255)
    -- START NEW FIELDS
    ,Five9AgentExtension__c         VARCHAR(100)
    ,Five9AgentName__c              VARCHAR(100)
    ,Five9Agent__c                  VARCHAR(100)
    ,Five9ANI__c                    VARCHAR(100)
    ,Five9CallType__c               VARCHAR(100)
    ,Five9Campaign__c               VARCHAR(250)
    ,Five9DistributionMode__c       VARCHAR(100)
    ,Five9DNIS__c                   VARCHAR(100)
    ,Five9EscalatedCallID__c        VARCHAR(150)
    ,Five9HandleTime__c             VARCHAR(150)
    ,Five9InteractionDuration__c    VARCHAR(150)
    ,Five9MediaSubtype__c           VARCHAR(250)
    ,Five9Queue__c                  VARCHAR(250)
    ,Five9SessionID__c              VARCHAR(250)
    ,Five9TalkAndHoldTimeInSeconds__c NUMBER(18,0)
    ,Five9TaskType__c               VARCHAR(250)
    ,Five9WrapTime__c               VARCHAR(250)
    ,Five9__Five9SessionID__c       VARCHAR(50)
    ,Five9__Five9TaskType__c        VARCHAR(100)
    -- END NEW FIELDS
    ,ETL_INSERTED_DATE              TIMESTAMP_NTZ(9) NOT NULL 
    ,ETL_INSERTED_BY                VARCHAR(100) NOT NULL 
    ,IS_CURRENT                     BOOLEAN NOT NULL 
    ,ETL_TASK_KEY                   NUMBER(38,0) NOT NULL
    ,HASH_DIFF_KEY                  VARCHAR(40) NOT NULL  
	,CONSTRAINT PK_SALESFORCE_TASK  PRIMARY KEY(TABLE_KEY)
	,CONSTRAINT AK1_SALESFORCE_TASK UNIQUE(ID, ETL_INSERTED_DATE)
); 

 /*ROLLBACK*/ 
DROP TABLE IF EXISTS SALESFORCE.TASK;