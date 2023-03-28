/*CHANGE*/ 
CREATE OR REPLACE VIEW STAGE.VW_SALESFORCE_YARDI_ROOMMATE__INSERT AS
WITH CTE AS (
    SELECT NULLIF(t.$1::STRING,'')                                             AS Id
           ,NULLIF(t.$2::STRING,'')                                            AS OwnerId
           ,TRY_TO_TIMESTAMP(NULLIF(t.$3::STRING,''))                          AS LastModifedById
           ,TRY_TO_TIMESTAMP(NULLIF(t.$4::STRING,''))                          AS LastModifiedDate
           ,TRY_TO_TIMESTAMP(NULLIF(t.$5::STRING,''))                          AS LastReferencedDate
           ,TRY_TO_TIMESTAMP(NULLIF(t.$6::STRING,''))                          AS LastViewedDate
           ,NULLIF(t.$7::STRING,'')                                            AS CreatedById
           ,TRY_TO_TIMESTAMP(NULLIF(t.$8::STRING,''))                          AS CreatedDate
           ,NULLIF(t.$9::STRING,'')                                            AS Name
           ,NULLIF(t.$10::STRING,'')                                           AS YardiProspect_ID__c
           ,NULLIF(t.$11::STRING,'')                                           AS Yardi_Roommate_ID__c
           ,NULLIF(t.$12::STRING,'')                                           AS Occupant_Type__c
           ,NULLIF(t.$13::STRING,'')                                           AS Relationship__c
           ,UTILITY.FN_PHONE_NUMBER_TO_NUMERIC(NULLIF(t.$14::STRING,''))       AS Phone_Number__c
           ,NULLIF(t.$15::STRING,'')                                           AS Email__c
           ,NULLIF(t.$16::STRING,'')                                           AS Lessee__c
           ,NULLIF(t.$17::STRING,'')                                           AS First_Name__c
           ,NULLIF(t.$18::STRING,'')                                           AS Last_Name__c

FROM @STAGE.AZSTAGE/SALESFORCE/YARDI_ROOMMATE/YARDI_ROOMMATE.csv (file_format => 'STAGE.CSV_FORMAT') AS t
    WHERE Id IS NOT NULL 
)

SELECT Id
       ,CreatedDate
       ,CreatedById
       ,Email__c
       ,First_Name__c
       ,LastModifedById
       ,LastModifiedDate
       ,LastReferencedDate
       ,LastViewedDate
       ,Last_Name__c
       ,Lessee__c
       ,Name
       ,Occupant_Type__c
       ,OwnerId
       ,Phone_Number__c
       ,Relationship__c
       ,YardiProspect_ID__c
       ,Yardi_Roommate_ID__c

FROM CTE
       QUALIFY ROW_NUMBER() OVER (PARTITION BY Formatted_Address_ID ORDER BY ID DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_SALESFORCE_YARDI_ROOMMATE__INSERT;