/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_SALESFORCE_LEAD_LEASING__INSERT AS 
WITH CTE AS (
    SELECT NULLIF(t.$1::STRING,'')                      AS ID
          ,NULLIF(t.$2::STRING,'')                      AS Name
          ,NULLIF(t.$3::STRING,'')                      AS Company
          ,NULLIF(t.$4::STRING,'')                      AS OwnerId
          ,NULLIF(t.$5::STRING,'')                      AS RecordTypeId
          ,TRY_TO_TIMESTAMP(NULLIF(t.$6::STRING,''))    AS CreatedDate
          ,NULLIF(t.$7::STRING,'')                      AS CreatedById
          ,NULLIF(t.$8::STRING,'')                      AS Status
          ,NULLIF(t.$9::STRING,'')                      AS City
          ,NULLIF(t.$10::STRING,'')                     AS Email
          ,TRY_TO_TIMESTAMP(NULLIF(t.$11::STRING,''))   AS LastActivityDate
          ,TRY_TO_TIMESTAMP(NULLIF(t.$12::STRING,''))   AS LastModifiedDate
          ,NULLIF(t.$13::STRING,'')                     AS LastModifiedById
          ,NULLIF(t.$14::STRING,'')                     AS Address__c
          ,TRY_TO_NUMBER(NULLIF(t.$15::STRING,''),4,1)  AS Baths__c
          ,TRY_TO_NUMBER(NULLIF(t.$16::STRING,''),4,0)  AS Beds__c
          ,TRY_TO_NUMBER(NULLIF(t.$17::STRING,''),4,0)  AS Days_on_Market__c
          ,NULLIF(t.$18::STRING,'')                     AS Latitude__c
          ,NULLIF(t.$19::STRING,'')                     AS Longitude__c
          ,TRY_TO_TIMESTAMP(NULLIF(t.$20::STRING,''))   AS Lead_Date__c
          ,NULLIF(t.$21::STRING,'')                     AS Lead_Source__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$22::STRING,''))     AS LeadManual__c
          ,NULLIF(t.$23::STRING,'')                     AS Market_MSA__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$24::STRING,''))     AS Matching_Rule__c
          ,TRY_TO_TIMESTAMP(NULLIF(t.$25::STRING,''))   AS Move_in_Date__c
          ,NULLIF(t.$26::STRING,'')                     AS Primary_Contact_Phone__c
          ,NULLIF(t.$27::STRING,'')                     AS Primary_Contact_Email__c
          ,NULLIF(t.$28::STRING,'')                     AS Priority__c
          ,NULLIF(t.$29::STRING,'')                     AS PostalCode
          ,NULLIF(t.$30::STRING,'')                     AS Property_of_Interest__c
          ,NULLIF(t.$31::STRING,'')                     AS Recent_Activity__c
          ,NULLIF(t.$32::STRING,'')                     AS Snowflake_Contact_Key__c
          ,NULLIF(t.$33::STRING,'')                     AS Street
          ,NULLIF(t.$34::STRING,'')                     AS State
          ,NULLIF(t.$35::STRING,'')                     AS Type__c
          ,NULLIF(t.$36::STRING,'')                     AS Unique_Id__c
          ,NULLIF(t.$37::STRING,'')                     AS Yardi_Master_Status__c
          ,NULLIF(t.$38::STRING,'')                     AS Yardi_Property__c
          ,NULLIF(t.$39::STRING,'')                     AS Yardi_Property_Code__c
          ,NULLIF(t.$40::STRING,'')                     AS Yardi_Property_Status__c 
        
    FROM @STAGE.AZSTAGE/SALESFORCE/LEAD_LEASING/LEAD_LEASING.csv (file_format => 'STAGE.CSV_FORMAT') AS t 
)
SELECT  ID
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
        
        ,CURRENT_TIMESTAMP::timestamp_ntz(9)            AS etl_inserted_date
        ,CURRENT_USER()                                 AS etl_inserted_by
        ,TRUE                                           AS is_current
FROM CTE 
WHERE ID IS NOT NULL 
  AND Primary_Contact_Phone__c IS NOT NULL
  AND RecordTypeId IN ('0123h000000VIukAAG','0123h000000VJ2PAAW','0123h000000VJK0AAO','0122h0000007WUWAA2','0122h0000007emFAAQ','0122h0000007jc4AAA')
QUALIFY ROW_NUMBER() OVER (PARTITION BY Primary_Contact_Phone__c ORDER BY ID DESC) = 1
;

/*ROLLBACK*/
SELECT 1;