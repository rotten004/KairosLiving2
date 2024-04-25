/*CHANGE*/
INSERT OVERWRITE INTO SALESFORCE.YARDI_PROPERTY
SELECT
    TABLE_KEY
    ,Id
    ,Formatted_Address_ID
    ,Acquisition_Date__c
    ,Active_Leads__c
    ,Active_Yardi_Guest_Cards__c
    ,Address__c
    ,NULL AS Amenity_Fee__c
    ,NULL AS Application_Link__c
    ,Bathrooms__c
    ,Bedrooms__c
    ,City__c
    ,NULL AS Concession_Amount__c
    ,NULL AS Concession_Description__c
    ,NULL AS Concession_End_Date__c
    ,NULL AS Concession_Start_Date__c
    ,CreatedById
    ,CreatedDate
    ,NULL AS Cross_Sell_Available__c
    ,Days_On_Market__c
    ,Homes__c
    ,IsDeleted
    ,LastActivityDate
    ,LastModifiedDate
    ,LastModifiedById
    ,LastReferencedDate
    ,LastViewedDate
    ,NULL AS Listed_Rental_Price__c
    ,NULL AS Listing_Agent__c
    ,Market_MSA__c
    ,NULL AS Marketing_Strategy__c
    ,Name
    ,OwnerId
    ,Rently_ID__c
    ,Rently_Marketing_Link__c
    ,NULL AS Rently_Property_Status__c
    ,NULL AS Short_URL_Application_Link__c
    ,NULL AS Short_URL_Rently_Marketing_Link__c
    ,Rent_Ready_Date__c
    ,Square_feet__c
    ,State__c
    ,SystemModstamp
    ,Type__c
    ,NULL AS Tenant_Status__c
    ,YardiGeoloc__Latitude__s
    ,YardiGeoloc__Longitude__s
    ,Yardi_Master_Status__c
    ,Yardi_Property_Code__c
    ,Yardi_Property_Status__c
    ,Yardi_Property_URL__c
    ,Zip__c

	,ETL_INSERTED_DATE 
	,ETL_INSERTED_BY 
	,IS_CURRENT 
	,ETL_TASK_KEY 
	,HASH_DIFF_KEY 

FROM SALESFORCE.YARDI_PROPERTY_BKP;

/*ROLLBACK*/
SELECT 1;