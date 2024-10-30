/*CHANGE*/ 
INSERT OVERWRITE INTO SALESFORCE.ACCOUNT
SELECT
    TABLE_KEY
	,Id
	,IsDeleted
	,MasterRecordId
	,Name
	,Type
	,RecordTypeId
	,ParentId
	,BillingStreet
	,BillingCity
	,BillingState
	,BillingPostalCode
	,BillingCountry
	,BillingLatitude
	,BillingLongitude
	,BillingGeocodeAccuracy
	,ShippingStreet
	,ShippingCity
	,ShippingState
	,ShippingPostalCode
	,ShippingCountry
	,ShippingLatitude
	,ShippingLongitude
	,ShippingGeocodeAccuracy
	,Phone
	,Website
	,PhotoUrl
	,Industry
	,NumberOfEmployees
	,Description
	,OwnerId
	,CreatedDate
	,CreatedById
	,LastModifiedDate
	,LastModifiedById
	,SystemModstamp
	,LastActivityDate
	,LastViewedDate
	,LastReferencedDate
	,Jigsaw
	,JigsawCompanyId
	,AccountSource
	,SicDesc
	,Subtype__c
	,Unique_ID__c
	,Address__c
	,City__c
	,State__c
	,Zip__c
	,Primary_Email__c
	,Primary_Phone__c
	,Closing_Date__c
	,Last_Inbound_Email__c
	,Opportunity__c
	,NULL AS RecordTypeName__c

	,ETL_INSERTED_DATE 
	,ETL_INSERTED_BY 
	,IS_CURRENT 
	,ETL_TASK_KEY 
	,HASH_DIFF_KEY

FROM SALESFORCE.ACCOUNT_BKP;

/*ROLLBACK*/ 
SELECT 1;