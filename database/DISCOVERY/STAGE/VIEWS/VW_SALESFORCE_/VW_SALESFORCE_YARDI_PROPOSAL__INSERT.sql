/*CHANGE*/ 
CREATE OR REPLACE VIEW STAGE.VW_SALESFORCE_YARDI_PROPOSAL__INSERT AS
WITH CTE AS (
    SELECT NULLIF(t.$1::STRING,'')                    AS Id
    ,NULLIF(t.$2::STRING,'')                          AS OwnerId
    ,NULLIF(t.$3::STRING,'')                          AS LastModifedById
    ,TRY_TO_TIMESTAMP(NULLIF(t.$4::STRING,''))        AS LastModifiedDate
    ,TRY_TO_TIMESTAMP(NULLIF(t.$5::STRING,''))        AS LastReferencedDate
    ,TRY_TO_TIMESTAMP(NULLIF(t.$6::STRING,''))        AS LastViewedDate
    ,NULLIF(t.$7::STRING,'')                          AS CreatedById
    ,TRY_TO_TIMESTAMP(NULLIF(t.$8::STRING,''))        AS CreatedDate
    ,NULLIF(t.$9::STRING,'')                          AS Name
    ,TRY_TO_NUMBER(NULLIF(t.$10::STRING,''),6,0)      AS Monthly_Rent__c
    ,TRY_TO_NUMBER(NULLIF(t.$11::STRING,''),6,0)      AS Monthly_Amenity_Fee__c
    ,TRY_TO_NUMBER(NULLIF(t.$12::STRING,''),6,0)      AS Addt_Monthly_Charges__c
    ,TRY_TO_NUMBER(NULLIF(t.$13::STRING,''),6,0)      AS Concession__c
    ,TRY_TO_NUMBER(NULLIF(t.$14::STRING,''),6,0)      AS Effective_Rate__c
    ,TRY_TO_NUMBER(NULLIF(t.$15::STRING,''),6,0)      AS Lease_Term_Months__c
    ,TRY_TO_TIMESTAMP(NULLIF(t.$16::STRING,''))       AS Start_Date__c
    ,TRY_TO_TIMESTAMP(NULLIF(t.$17::STRING,''))       AS End_Date__c
    ,NULLIF(t.$18::STRING,'')                         AS Status__c
    ,TRY_TO_TIMESTAMP(NULLIF(t.$19::STRING,''))       AS Created_Date__c
    ,TRY_TO_TIMESTAMP(NULLIF(t.$20::STRING,''))       AS Updated_Date__c
    ,NULLIF(t.$21::STRING,'')                         AS Yardi_Link__c
    ,NULLIF(t.$22::STRING,'')                         AS YardiProspect_ID__c

FROM @STAGE.AZSTAGE/SALESFORCE/YARDI_PROPOSAL/YARDI_PROPOSAL.csv (file_format => 'STAGE.CSV_FORMAT') AS t
    WHERE Id IS NOT NULL 
)

SELECT Id
    ,Addt_Monthly_Charges__c
    ,Concession__c
    ,CreatedDate
    ,CreatedById
    ,Created_Date__c
    ,Effective_Date__c
    ,End_Date__c
    ,LastModifedById
    ,LastModifiedDate
    ,LastReferencedDate
    ,LastViewedDate
    ,Lease_Term_Months__c
    ,Monthly_Amenity_Fee__c
    ,Monthly_Rent__c
    ,Name
    ,OwnerId
    ,Start_Date__c
    ,Status__c
    ,Updated_Date__c
    ,YardiProspect_ID__c
    ,Yardi_Link__c

FROM CTE
       QUALIFY ROW_NUMBER() OVER (PARTITION BY Formatted_Address_ID ORDER BY ID DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_SALESFORCE_YARDI_PROPOSAL__INSERT;