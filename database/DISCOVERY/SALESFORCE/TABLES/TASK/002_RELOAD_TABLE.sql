/*CHANGE*/
INSERT OVERWRITE INTO SALESFORCE.TASK
SELECT
    TABLE_KEY
	,Id
	,WhoId
	,WhatId
	,WhoCount
	,WhatCount
	,Subject
	,ActivityDate
	,Status
	,Priority
	,IsHighPriority
	,OwnerId
	,Description
	,IsDeleted
	,AccountId
	,IsClosed
	,CreatedDate
	,CreatedById
	,LastModifiedDate
	,LastModifiedById
	,SystemModstamp
	,IsArchived
	,CallDurationInSeconds
	,CallType
	,CallDisposition
	,CallObject
	,ReminderDateTime
	,IsReminderSet
	,TaskSubtype
	,CompletedDateTime
	,Related_Deal_Stage__c
	,Opportunity__c
	,Created_from_InContact__c
	,Non_Relatable_emails__c
	,Case__c
	,Opportunity_Record_Type__c
	,Opportunity_Stage_Name__c
	,Case_Origin__c
    ,Type__c
    ,Call_Attempt_Number__c
    ,Call_Result__c
    ,Rently_Subject__c
    ,Yardi_Property_Code__c
	,Property_Id__c
    ,Address__c
    ,Inbound_Outbound__c
    ,Contact_Type__c
	-- START NEW FIELDS
	,NULL AS Five9AgentExtension__c
	,NULL AS Five9AgentName__c
	,NULL AS Five9Agent__c
	,NULL AS Five9ANI__c
	,NULL AS Five9CallType__c
	,NULL AS Five9Campaign__c
	,NULL AS Five9DistributionMode__c
	,NULL AS Five9DNIS__c
	,NULL AS Five9EscalatedCallID__c
	,NULL AS Five9HandleTime__c
	,NULL AS Five9InteractionDuration__c
	,NULL AS Five9MediaSubtype__c
	,NULL AS Five9Queue__c
	,NULL AS Five9SessionID__c
	,NULL AS Five9TalkAndHoldTimeInSeconds__c
	,NULL AS Five9TaskType__c
	,NULL AS Five9WrapTime__c
	,NULL AS Five9__Five9SessionID__c
	,NULL AS Five9__Five9TaskType__c
	-- End New Fields
	,ETL_INSERTED_DATE 
	,ETL_INSERTED_BY 
	,IS_CURRENT 
	,ETL_TASK_KEY 
	,HASH_DIFF_KEY

FROM SALESFORCE.TASK_BKP;

/*ROLLBACK*/
SELECT 1;