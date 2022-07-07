/*CHANGE*/ 

CREATE OR REPLACE VIEW STAGE.VW_SALESFORCE_INSPECTION__INSERT AS
WITH CTE AS (
        SELECT NULLIF(t.$1::STRING,'')                                AS Id
        ,NULLIF(t.$2::STRING,'')                                AS OwnerId
        ,NULLIF(t.$3::STRING,'')                                AS IsDeleted
        ,NULLIF(t.$4::STRING,'')                                AS Name
        ,NULLIF(t.$5::STRING,'')                                AS CreatedDate
        ,NULLIF(t.$6::STRING,'')                                AS CreatedById
        ,NULLIF(t.$7::STRING,'')                                AS LastModifiedDate
        ,NULLIF(t.$8::STRING,'')                                AS LastModifiedById
        ,NULLIF(t.$9::STRING,'')                                AS SystemModstamp
        ,NULLIF(t.$10::STRING,'')                                AS LastActivityDate
        ,NULLIF(t.$11::STRING,'')                                AS LastViewedDate
        ,NULLIF(t.$12::STRING,'')                                AS LastReferencedDate
        ,NULLIF(t.$13::STRING,'')                                AS Homes__c
        ,NULLIF(t.$14::STRING,'')                                AS Inspection_ID__c
        ,NULLIF(t.$15::STRING,'')                                AS Order_ID__c
        ,NULLIF(t.$16::STRING,'')                                AS Inspection_Status__c
        ,TRY_TO_NUMBER(NULLIF(t.$17::STRING,''),18,0)                                AS Inspection_Price__c
        ,NULLIF(t.$18::STRING,'')                                AS Safety_Deficiencies__c
        ,NULLIF(t.$19::STRING,'')                                AS Inspector_Business_Name__c
        ,NULLIF(t.$20::STRING,'')                                AS Inspection_Type__c
        ,NULLIF(t.$21::STRING,'')                                AS Web_URL__c
        ,NULLIF(t.$22::STRING,'')                                AS File_Url__c
        ,NULLIF(t.$23::STRING,'')                                AS Inspected_At__c
        ,NULLIF(t.$24::STRING,'')                                AS Repair_Deficiencies__c
        ,NULLIF(t.$25::STRING,'')                                AS Monitor_Deficiencies__c
        ,TRY_TO_NUMBER(NULLIF(t.$26::STRING,''),18,0)                                AS Inspectify_Beds__c
        ,TRY_TO_NUMBER(NULLIF(t.$27::STRING,''),18,0)                                AS Inspectify_Full_Baths__c
        ,TRY_TO_NUMBER(NULLIF(t.$28::STRING,''),18,0)                                AS Inspectify_Half_Baths__c
        ,NULLIF(t.$29::STRING,'')                                AS Inspectify_Coordinates__c
        ,NULLIF(t.$30::STRING,'')                                AS Inspectify_Water_Source__c
        ,NULLIF(t.$31::STRING,'')                                AS Inspectify_Mailbox_Cluster__c
        ,NULLIF(t.$32::STRING,'')                                AS Inspectify_Missing_Appliances__c
        FROM @STAGE.AZSTAGE/SALESFORCE/INSPECTION/INSPECTION.csv (file_format => 'STAGE.CSV_FORMAT') AS t
    WHERE Id IS NOT NULL AND Homes__c IS NOT NULL
)


SELECT Id
    ,OwnerId
    ,IsDeleted
    ,Name
    ,CreatedDate
    ,CreatedById
    ,LastModifiedDate
    ,LastModifiedById
    ,SystemModstamp
    ,LastActivityDate
    ,LastViewedDate
    ,LastReferencedDate
    ,Homes__c
    ,Inspection_ID__c
    ,Order_ID__c
    ,Inspection_Status__c
    ,Inspection_Price__c
    ,Safety_Deficiencies__c
    ,Inspector_Business_Name__c
    ,Inspection_Type__c
    ,Web_URL__c
    ,File_Url__c
    ,Inspected_At__c
    ,Repair_Deficiencies__c
    ,Monitor_Deficiencies__c
    ,Inspectify_Beds__c
    ,Inspectify_Full_Baths__c
    ,Inspectify_Half_Baths__c
    ,Inspectify_Coordinates__c
    ,Inspectify_Water_Source__c
    ,Inspectify_Mailbox_Cluster__c
    ,Inspectify_Missing_Appliances__c
    ,CURRENT_TIMESTAMP::timestamp_ntz(9)         AS etl_inserted_date
    ,CURRENT_USER()                              AS etl_inserted_by
    ,TRUE              AS is_current
    FROM CTE

;

/*ROLLBACK*/
SELECT 1;