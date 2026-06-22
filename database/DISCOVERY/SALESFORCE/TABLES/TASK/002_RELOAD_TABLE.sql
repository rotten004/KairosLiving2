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
	,Five9AgentExtension__c
	,Five9AgentName__c
	,Five9Agent__c
	,Five9ANI__c
	,Five9CallType__c
	,Five9Campaign__c
	,Five9DistributionMode__c
	,Five9DNIS__c
	,Five9EscalatedCallID__c
	,Five9HandleTime__c
	,Five9InteractionDuration__c
	,Five9MediaSubtype__c
	,Five9Queue__c
	,Five9SessionID__c
	,Five9TalkAndHoldTimeInSeconds__c
	,Five9TaskType__c
	,Five9WrapTime__c
	,Five9__Five9SessionID__c
	,Five9__Five9TaskType__c
	-- Start New Fields
	,NULL AS Application_Fee__c
	,NULL AS Concessions_Realtor__c
	,NULL AS Construction_Cert_Date__c
	,NULL AS Cover_Photo_Uploaded_to_Listing__c
	,NULL AS Currently_on_Waitlist__c
	,NULL AS hCode__c
	,NULL AS Houselens_Reactivation__c
	,NULL AS ILS_Syndication__c
	,NULL AS Inventory_Control__c
	,NULL AS Kairos_Living_Approval__c
	,NULL AS KL_Website__c
	,NULL AS Lawn_Maintenance_Included__c
	,NULL AS Listing_Preview__c
	,NULL AS Market__c
	,NULL AS Marketing_Certification_Date__c
	,NULL AS Marketing_Photo_Source__c
	,NULL AS Original_Rent_Ready_Date__c
	,NULL AS Photo_Order_Date_if_pending__c
	,NULL AS Price_Verified_and_Updated__c
	,NULL AS Property_Address_City_State__c
	,NULL AS Rent_Amount__c
	,NULL AS Rent_Updated_On__c
	,NULL AS Rently_Activation_Self_Showing_Date__c
	,NULL AS ToG_Agent__c
	,NULL AS ToG_Type__c
	,NULL AS Uncheck_Autocorrect_Address_Verify_Coo__c
	,NULL AS UNIQUE_LISTING_DESCRIPTION__c
	,NULL AS Update_Listing_Description_Remove_Com__c
	,NULL AS Upload_Listing_Photos__c
	,NULL AS Virtual_Tour__c
	,NULL AS Waitlist_Activation__c
	,NULL AS Work_Order__c
	-- End New Fields
	,ETL_INSERTED_DATE
	,ETL_INSERTED_BY 
	,IS_CURRENT 
	,ETL_TASK_KEY 
	,HASH_DIFF_KEY

FROM SALESFORCE.TASK_BKP;

/*ROLLBACK*/
SELECT 1;