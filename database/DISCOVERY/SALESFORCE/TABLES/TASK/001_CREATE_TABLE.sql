/*CHANGE*/ 
 
 CREATE OR REPLACE TABLE SALESFORCE.TASK (
	TABLE_KEY              			VARCHAR(50) NOT NULL
	,Id                    			VARCHAR(18)
	,WhoId                    		VARCHAR(18)
	,WhatId                    		VARCHAR(18)
	,WhoCount                    	VARCHAR(255)
	,WhatCount                    	VARCHAR(255)
	,Subject                    	VARCHAR(255)
	,ActivityDate                   DATE
	,Status                    		VARCHAR(255)
	,Priority                    	VARCHAR(20)
	,IsHighPriority                 BOOLEAN
	,OwnerId                    	VARCHAR(18)
	,Description                    VARCHAR(32000)
	,IsDeleted                    	BOOLEAN
	,AccountId                    	VARCHAR(18)
	,IsClosed                    	BOOLEAN
	,CreatedDate                    DATE
	,CreatedById                    VARCHAR(18)
	,LastModifiedDate               DATE
	,LastModifiedById               VARCHAR(18)
	,SystemModstamp                 DATE
	,IsArchived                     BOOLEAN
	,CallDurationInSeconds          VARCHAR(255)
	,CallType                    	VARCHAR(40)
	,CallDisposition                VARCHAR(255)
	,CallObject                     VARCHAR(255)
	,ReminderDateTime               DATE
	,IsReminderSet                  BOOLEAN
--	,RecurrenceActivityId                    VARCHAR(18)
--	,IsRecurrence                    BOOLEAN
--	,RecurrenceStartDateOnly                    DATE
--	,RecurrenceEndDateOnly                    DATE
--	,RecurrenceTimeZoneSidKey                    VARCHAR(40)
--	,RecurrenceType                    VARCHAR(40)
--	,RecurrenceInterval                    VARCHAR(0)
--	,RecurrenceDayOfWeekMask                    VARCHAR(0)
--	,RecurrenceDayOfMonth                    VARCHAR(0)
--	,RecurrenceInstance                    VARCHAR(40)
--	,RecurrenceMonthOfYear                    VARCHAR(40)
--	,RecurrenceRegeneratedType                    VARCHAR(40)
	,TaskSubtype                    VARCHAR(40)
	,CompletedDateTime              DATE
	,Related_Deal_Stage__c          VARCHAR(255)
	,Opportunity__c                 VARCHAR(18)
	,Created_from_InContact__c      BOOLEAN
	,Non_Relatable_emails__c        BOOLEAN
	,Case__c                    	VARCHAR(18)
	,Opportunity_Record_Type__c     VARCHAR(1300)
	,Opportunity_Stage_Name__c      VARCHAR(255)
	,Case_Origin__c                 VARCHAR(1300)
	-- Start New Fields
    ,Type__c                        VARCHAR(255)
    ,Call_Attempt_Number__c         NUMBER(4,0)
    ,Call_Result__c                 VARCHAR(255)
    ,Rently_Subject__c              VARCHAR(255)
    ,Yardi_Property_Code__c         VARCHAR(255)
    -- End New Fields
	,ETL_INSERTED_DATE              TIMESTAMP_NTZ(9) NOT NULL 
	,ETL_INSERTED_BY                VARCHAR(100) NOT NULL 
	,IS_CURRENT                     BOOLEAN NOT NULL 
	,ETL_TASK_KEY                   NUMBER(38,0) NOT NULL 
	,HASH_DIFF_KEY                  VARCHAR(40) NOT NULL 
	,CONSTRAINT PK_SALESFORCE_TASK  PRIMARY KEY(TABLE_KEY)
	,CONSTRAINT AK1_SALESFORCE_TASK UNIQUE(ID, ETL_INSERTED_DATE))
; 

 /*ROLLBACK*/ 
DROP TABLE IF EXISTS SALESFORCE.TASK;