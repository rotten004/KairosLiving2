/*CHANGE*/ 
CREATE OR REPLACE VIEW STAGE.VW_SALESFORCE_YARDI_PROPERTY__INSERT AS
WITH CTE AS (
    SELECT NULLIF(t.$1::STRING,'')                          AS Id
          ,TRY_TO_TIMESTAMP(NULLIF(t.$2::STRING,''))        AS Acquisition_Date__c
          ,TRY_TO_NUMBER(NULLIF(t.$3::STRING,''),18,0)      AS Active_Leads__c
          ,TRY_TO_NUMBER(NULLIF(t.$4::STRING,''),18,0)      AS Active_Yardi_Guest_Cards__c
          ,NULLIF(t.$5::STRING,'')                          AS Address__c
          ,TRY_TO_NUMBER(NULLIF(t.$6::STRING,''),4,1)       AS Bathrooms__c 
          ,TRY_TO_NUMBER(NULLIF(t.$7::STRING,''),4,0)       AS Bedrooms__c 
          ,NULLIF(t.$8::STRING,'')                          AS City__c 
          ,NULLIF(t.$9::STRING,'')                          AS CreatedById
          ,TRY_TO_TIMESTAMP(NULLIF(t.$10::STRING,''))       AS CreatedDate
          ,NULLIF(t.$11::STRING,'')                         AS Homes__c 
          ,TRY_TO_BOOLEAN(NULLIF(t.$12::STRING,''))         AS IsDeleted
          ,TRY_TO_TIMESTAMP(NULLIF(t.$13::STRING,''))       AS LastActivityDate
          ,TRY_TO_TIMESTAMP(NULLIF(t.$14::STRING,''))       AS LastModifiedDate
          ,NULLIF(t.$15::STRING,'')                         AS LastModifiedById
          ,TRY_TO_TIMESTAMP(NULLIF(t.$16::STRING,''))       AS LastReferencedDate
          ,TRY_TO_TIMESTAMP(NULLIF(t.$17::STRING,''))       AS LastViewedDate
          ,NULLIF(t.$18::STRING,'')                         AS Market_MSA__c 
          ,NULLIF(t.$19::STRING,'')                         AS Name
          ,NULLIF(t.$20::STRING,'')                         AS OwnerId
          ,TRY_TO_NUMBER(NULLIF(t.$21::STRING,''),38,0)     AS Square_feet__c 
          ,NULLIF(t.$22::STRING,'')                         AS State__c 
          ,TRY_TO_TIMESTAMP(NULLIF(t.$23::STRING,''))       AS SystemModstamp
          ,NULLIF(t.$24::STRING,'')                         AS Type__c 
          ,NULLIF(t.$25::STRING,'')                         AS Yardi_Master_Status__c
          ,NULLIF(t.$26::STRING,'')                         AS Yardi_Property_Code__c
          ,NULLIF(t.$27::STRING,'')                         AS Yardi_Property_Status__c
          ,NULLIF(t.$28::STRING,'')                         AS Zip__c
          ,NULLIF(t.$29::STRING,'')                         AS Yardi_Property_URL
          ,TRY_TO_NUMBER(NULLIF(t.$30::STRING,''),38,0)     AS Days_On_Market__c
          ,TRY_TO_TIMESTAMP(NULLIF(t.$31::STRING,''))       AS Rent_Ready_Date__c
          ,NULLIF(t.$32::STRING,'')                         AS Rently_ID__c
          ,NULLIF(t.$33::STRING,'')                         AS Rently_Marketing_Link__c
          ,NULLIF(t.$34::STRING,'')                         AS YardiGeoloc__Latitude__s
          ,NULLIF(t.$35::STRING,'')                         AS YardiGeoloc__Longitude__s
          ,NULLIF(t.$36::STRING,'')                         AS Rently_Property_Status__c
          ,NULLIF(t.$37::STRING,'')                         AS Tenant_Status__c
          ,TRY_TO_NUMBER(NULLIF(t.$38::STRING,''))          AS Listed_Rental_Price__c
          ,TRY_TO_NUMBER(NULLIF(t.$39::STRING,''))          AS Amenity_Fee__c
          ,TRY_TO_NUMBER(NULLIF(t.$40::STRING,''))          AS Cross_Sell_Available__c
          ,NULLIF(t.$41::STRING,'')                         AS Concession_Description__c
          ,TRY_TO_NUMBER(NULLIF(t.$42::STRING,''))          AS Concession_Amount__c
          ,TRY_TO_TIMESTAMP(NULLIF(t.$43::STRING,''))       AS Concession_Start_Date__c
          ,TRY_TO_TIMESTAMP(NULLIF(t.$44::STRING,''))       AS Concession_End_Date__c
          ,NULLIF(t.$45::STRING,'')                         AS Application_Link__c
          ,NULLIF(t.$46::STRING,'')                         AS Marketing_Strategy__c
          ,NULLIF(t.$47::STRING,'')                         AS Listing_Agent__c
          ,NULLIF(t.$48::STRING,'')                         AS Short_URL_Application_Link__c
          ,NULLIF(t.$49::STRING,'')                         AS Short_URL_Rently_Marketing_Link__c
          ,NULLIF(t.$50::STRING,'')                         AS Findigs_Application_Link__c
          ,NULLIF(t.$51::STRING,'')                         AS Short_URL_Findigs_Application_Link__c
          ,NULLIF(t.$52::STRING,'')                         AS Property_Sale_Date__c
          ,NULLIF(t.$53::STRING,'')                         AS Acquisition_Status__c
          ,TRY_TO_NUMBER(NULLIF(t.$54::STRING,''),18,0)     AS Days_Ready__c
          ,NULLIF(t.$55::STRING,'')                         AS Reserved_Group__c
          ,NULLIF(t.$56::STRING,'')                         AS Community_Deal_Name__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$57::STRING,''))         AS Fenced_In_Yard__c
          ,NULLIF(t.$58::STRING,'')                         AS Floorplan_Model__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$59::STRING,''))         AS HOA_Required__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$60::STRING,''))         AS Major_Pest_Issues__c
          ,TRY_TO_NUMBER(NULLIF(t.$61::STRING,''),18,0)     AS Active_Groups_Count__c
          ,NULLIF(t.$62::STRING,'')                         AS Installed_Device_Smart_Lock__c
          ,NULLIF(t.$63::STRING,'')                         AS Leasing_Requirements__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$64::STRING,''))         AS On_Hold__c
          ,NULLIF(t.$65::STRING,'')                         AS Hold_Reasons__c
          -- Begin New Fields
          ,TRY_TO_TIMESTAMP(NULLIF(t.$66::STRING,''))       AS Leasing_Cycle_Start_Date__c
          ,TRY_TO_TIMESTAMP(NULLIF(t.$67::STRING,''))       AS Marketing_L1_Completed_Date__c
          ,TRY_TO_NUMBER(NULLIF(t.$68::STRING,''),18,0)     AS Days_In_Marketing__c
          ,TRY_TO_TIMESTAMP(NULLIF(t.$69::STRING,''))       AS Marketing_Certified_Date__c
          ,TRY_TO_TIMESTAMP(NULLIF(t.$70::STRING,''))       AS Construction_Certified_Date__c
          ,TRY_TO_TIMESTAMP(NULLIF(t.$71::STRING,''))       AS Last_Rent_Change_Date__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$72::STRING,''))         AS Is_Occupied_Waitlist__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$73::STRING,''))         AS Is_Vacant_Waitlist__c
          -- End New Fields
      FROM @STAGE.AZSTAGE/SALESFORCE/YARDI_PROPERTY/YARDI_PROPERTY.csv (file_format => 'STAGE.CSV_FORMAT') AS t
    WHERE Id IS NOT NULL 
       AND Address__c IS NOT NULL 
       AND City__c IS NOT NULL 
       AND State__c IS NOT NULL 
       AND Zip__c IS NOT NULL
)
SELECT Id
      ,UTILITY.FN_BUILD_ADDRESS_ID(Address__c, NULL, City__c, State__c, Zip__c)     AS Formatted_Address_ID 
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
      ,Rently_Property_Status__c
      ,Short_URL_Application_Link__c
      ,Short_URL_Rently_Marketing_Link__c
      ,Square_feet__c
      ,State__c
      ,SystemModstamp
      ,Tenant_Status__c
      ,Type__c
      ,Yardi_Master_Status__c
      ,Yardi_Property_Code__c
      ,Yardi_Property_Status__c
      ,Zip__c
      ,Yardi_Property_URL
      ,Days_On_Market__c
      ,Rent_Ready_Date__c
      ,Rently_ID__c
      ,Rently_Marketing_Link__c
      ,YardiGeoloc__Latitude__s
      ,YardiGeoloc__Longitude__s
      ,Findigs_Application_Link__c
      ,Short_URL_Findigs_Application_Link__c
      ,Property_Sale_Date__c
      ,Acquisition_Status__c
      ,Days_Ready__c
      ,Reserved_Group__c
      ,Community_Deal_Name__c
      ,Fenced_In_Yard__c
      ,Floorplan_Model__c
      ,HOA_Required__c
      ,Major_Pest_Issues__c
      ,Active_Groups_Count__c
      ,Installed_Device_Smart_Lock__c
      ,Leasing_Requirements__c
      ,On_Hold__c
      ,Hold_Reasons__c
      -- Begin New Fields
      ,Leasing_Cycle_Start_Date__c
      ,Marketing_L1_Completed_Date__c
      ,Days_In_Marketing__c
      ,Marketing_Certified_Date__c
      ,Construction_Certified_Date__c
      ,Last_Rent_Change_Date__c
      ,Is_Occupied_Waitlist__c
      ,Is_Vacant_Waitlist__c
      -- End New Fields
      ,CURRENT_TIMESTAMP::timestamp_ntz(9)          AS etl_inserted_date
      ,CURRENT_USER()                               AS etl_inserted_by
      ,TRUE                                         AS is_current
  FROM CTE
       QUALIFY ROW_NUMBER() OVER (PARTITION BY Formatted_Address_ID ORDER BY ID DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_SALESFORCE_YARDI_PROPERTY__INSERT;