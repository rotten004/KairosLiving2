/*CHANGE*/
INSERT OVERWRITE INTO SALESFORCE.LEAD_LEASING
SELECT
    TABLE_KEY
    ,Id
    ,Name
    ,Company
    ,OwnerId
    ,RecordTypeId
    ,CreatedDate
    ,CreatedById
    ,Status
    ,City
    ,Email
    ,LastActivityDate
    ,LastModifiedDate
    ,LastModifiedById
    ,Address__c
    ,Baths__c
    ,Beds__c
    ,Days_on_Market__c
    ,Latitude__c
    ,Longitude__c
    ,Lead_Date__c
    ,Lead_Source__c
    ,LeadManual__c
    ,Market_MSA__c
    ,Matching_Rule__c
    ,Move_in_Date__c
    ,Primary_Contact_Phone__c
    ,Primary_Contact_Email__c
    ,Priority__c
    ,PostalCode
    ,Property_of_Interest__c
    ,Recent_Activity__c
    ,Snowflake_Contact_Key__c
    ,Street
    ,State
    ,Type__c
    ,Unique_Id__c
    ,Yardi_Master_Status__c
    ,Yardi_Property__c
    ,Yardi_Property_Code__c
    ,Yardi_Property_Status__c
    ,Scheduled_Showing_Date__c
    ,Rent_Ready_Date__c
    ,Listed_Rental_Price__c  
    ,Active_Yardi_Guest_Cards__c  
    ,Amenity_Fee__c
    ,Concession_Amount__c 
    ,Rently_Property_Status__c
    ,Date_Entered_Status__c
    ,Rently_Showing_Status__c
    ,Yardi_Prospects__c
    ,Days_in_Status__c
    ,Hot_Lead__c
    ,Self_Reported_Credit_Score_Max__c
    ,Self_Reported_Credit_Score_Min__c
    ,Employment_Details__c
    ,Pet_Detail__c
    ,NULL as Deal_Source__c -- Assuming this column is not available in the source data, setting it to NULL

    ,ETL_INSERTED_DATE 
	,ETL_INSERTED_BY 
	,IS_CURRENT 
	,ETL_TASK_KEY 
	,HASH_DIFF_KEY 

FROM SALESFORCE.LEAD_LEASING_BKP;


/*ROLLBACK*/
SELECT 1;