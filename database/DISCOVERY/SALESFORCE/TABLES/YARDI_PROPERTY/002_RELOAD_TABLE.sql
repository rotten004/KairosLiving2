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
    ,Amenity_Fee__c
    ,Application_Link__c
    ,Bathrooms__c
    ,Bedrooms__c
    ,City__c
    ,Concession_Amount__c
    ,Concession_Description__c
    ,Concession_End_Date__c
    ,Concession_Start_Date__c
    ,CreatedById
    ,CreatedDate
    ,Cross_Sell_Available__c
    ,Days_On_Market__c
    ,Homes__c
    ,IsDeleted
    ,LastActivityDate
    ,LastModifiedDate
    ,LastModifiedById
    ,LastReferencedDate
    ,LastViewedDate
    ,Listed_Rental_Price__c
    ,Listing_Agent__c
    ,Market_MSA__c
    ,Marketing_Strategy__c
    ,Name
    ,OwnerId
    ,Rently_ID__c
    ,Rently_Marketing_Link__c
    ,Rently_Property_Status__c
    ,Short_URL_Application_Link__c
    ,Short_URL_Rently_Marketing_Link__c
    ,Rent_Ready_Date__c
    ,Square_feet__c
    ,State__c
    ,SystemModstamp
    ,Type__c
    ,Tenant_Status__c
    ,YardiGeoloc__Latitude__s
    ,YardiGeoloc__Longitude__s
    ,Yardi_Master_Status__c
    ,Yardi_Property_Code__c
    ,Yardi_Property_Status__c
    ,Yardi_Property_URL__c
    ,Zip__c
    ,Findigs_Application_Link__c
    ,Short_URL_Findigs_Application_Link__c
    ,Property_Sale_Date__c
    ,Community_Deal_Name__c
    ,Fenced_In_Yard__c
    ,Floorplan_Model__c
    ,HOA_Required__c
    ,Acquisition_Status__c
    ,Days_Ready__c
    ,Major_Pest_Issues__c
    ,Reserved_Group__c
    ,Active_Groups_Count__c
    ,Installed_Device_Smart_Lock__c
    ,Leasing_Requirements__c
    ,On_Hold__c
    ,Hold_Reasons__c

    ,NULL AS Leasing_Cycle_Start_Date__c
    ,NULL AS Marketing_L1_Completed_Date__c
    ,NULL AS Days_In_Marketing__c
    ,NULL AS Marketing_Certified_Date__c
    ,NULL AS Construction_Certified_Date__c
    ,NULL AS Last_Rent_Change_Date__c
    ,NULL AS Is_Occupied_Waitlist__c
    ,NULL AS Is_Vacant_Waitlist__c

	,ETL_INSERTED_DATE
	,ETL_INSERTED_BY
	,IS_CURRENT
	,ETL_TASK_KEY
	,HASH_DIFF_KEY

FROM SALESFORCE.YARDI_PROPERTY_BKP;

/*ROLLBACK*/
SELECT 1;