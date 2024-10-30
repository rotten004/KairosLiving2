/*CHANGE*/ 
INSERT OVERWRITE INTO SALESFORCE.CONTACT
SELECT
    TABLE_KEY
	,Id
	,IsDeleted
	,MasterRecordId
	,AccountId
	,LastName
	,FirstName
	,Salutation
	,MiddleName
	,Suffix
	,Name
	,MailingStreet
	,MailingCity
	,MailingState
	,MailingPostalCode
	,MailingCountry
	,MailingLatitude
	,MailingLongitude
	,MailingGeocodeAccuracy
	,Phone
	,Fax
	,MobilePhone
	,ReportsToId
	,Email
	,Title
	,Department
	,OwnerId
	,CreatedDate
	,CreatedById
	,LastModifiedDate
	,LastModifiedById
	,SystemModstamp
	,LastActivityDate
	,LastCURequestDate
	,LastCUUpdateDate
	,LastViewedDate
	,LastReferencedDate
	,EmailBouncedReason
	,EmailBouncedDate
	,IsEmailBounced
	,PhotoUrl
	,Jigsaw
	,JigsawContactId
	,IndividualId
	,Deal__c
	,Additional_Seller__c
	,Additional_Seller_2__c
	,Additional_Broker__c
	,Region__c
	,Contact_Type__c
	,Contact_Subtype__c
	,Primary_Contact_Phone__c
	,smagicinteract__SMSOptOut__c
	,null as Tags__c
	
	,ETL_INSERTED_DATE 
	,ETL_INSERTED_BY 
	,IS_CURRENT 
	,ETL_TASK_KEY 
	,HASH_DIFF_KEY 

FROM SALESFORCE.CONTACT_BKP;

/*ROLLBACK*/ 
SELECT 1;