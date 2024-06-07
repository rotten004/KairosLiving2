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
    -- Start New Fields
	,NULL AS Property_Id__c
    ,NULL AS Address__c
    ,NULL AS Inbound_Outbound__c
    ,NULL AS Contact_Type__c
	-- End New Fields
	,ETL_INSERTED_DATE 
	,ETL_INSERTED_BY 
	,IS_CURRENT 
	,ETL_TASK_KEY 
	,HASH_DIFF_KEY

FROM SALESFORCE.TASK_BKP;

/*ROLLBACK*/
SELECT 1;