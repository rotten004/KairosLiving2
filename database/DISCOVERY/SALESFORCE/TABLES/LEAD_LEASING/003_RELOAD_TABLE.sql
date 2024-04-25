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
    ,NULL AS Scheduled_Showing_Date__c
    ,NULL AS Rent_Ready_Date__c
    ,NULL AS Listed_Rental_Price__c  
    ,NULL AS Active_Yardi_Guest_Cards__c  
    ,NULL AS Amenity_Fee__c
    ,NULL AS Concession_Amount__c 
    ,NULL AS Rently_Property_Status__c
    ,NULL AS Date_Entered_Status__c
    ,NULL AS Rently_Showing_Status__c
    ,NULL AS Yardi_Prospects__c
    ,NULL AS Days_in_Status__c
    ,NULL AS Hot_Lead__c
    ,NULL AS Self_Reported_Credit_Score_Max__c
    ,NULL AS Self_Reported_Credit_Score_Min__c
    ,NULL AS Employment_Details__c
    ,NULL AS Pet_Detail__c
    ,ETL_INSERTED_DATE 
	,ETL_INSERTED_BY 
	,IS_CURRENT 
	,ETL_TASK_KEY 
	,HASH_DIFF_KEY 

FROM SALESFORCE.LEAD_LEASING_BKP;


/*ROLLBACK*/
SELECT 1;