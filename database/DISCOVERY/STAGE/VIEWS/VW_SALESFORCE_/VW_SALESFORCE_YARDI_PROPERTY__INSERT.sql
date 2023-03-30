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
          
          ,TRY_TO_NUMBER(NULLIF(t.$36::STRING,''),38,0)     AS Rehab_Budget__c
          ,TRY_TO_TIMESTAMP(NULLIF(t.$37::STRING,''))       AS Rehab_Complete__c
          ,TRY_TO_NUMBER(NULLIF(t.$38::STRING,''),38,0)     AS Listed_Rental_Price__c
          ,NULLIF(t.$38::STRING,'')                         AS HOA_Restrictions__c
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
      ,Bathrooms__c
      ,Bedrooms__c
      ,City__c
      ,CreatedById
      ,CreatedDate
      ,Days_On_Market__c
      ,HOA_Restrictions__c
      ,Homes__c
      ,IsDeleted
      ,LastActivityDate
      ,LastModifiedDate
      ,LastModifiedById
      ,LastReferencedDate
      ,LastViewedDate
      ,Listed_Rental_Price__c
      ,Market_MSA__c
      ,Name
      ,OwnerId
      ,Rehab_Budget__c
      ,Rehab_Complete__c
      ,Rent_Ready_Date__c
      ,Rently_ID__c
      ,Rently_Marketing_Link__c
      ,Square_feet__c
      ,State__c
      ,SystemModstamp
      ,Type__c
      ,YardiGeoloc__Latitude__s
      ,YardiGeoloc__Longitude__s
      ,Yardi_Master_Status__c
      ,Yardi_Property_Code__c
      ,Yardi_Property_Status__c
      ,Yardi_Property_URL
      ,Zip__c
      
      ,CURRENT_TIMESTAMP::timestamp_ntz(9)          AS etl_inserted_date
      ,CURRENT_USER()                               AS etl_inserted_by
      ,TRUE                                         AS is_current
  FROM CTE
       QUALIFY ROW_NUMBER() OVER (PARTITION BY Formatted_Address_ID ORDER BY ID DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_SALESFORCE_YARDI_PROPERTY__INSERT;