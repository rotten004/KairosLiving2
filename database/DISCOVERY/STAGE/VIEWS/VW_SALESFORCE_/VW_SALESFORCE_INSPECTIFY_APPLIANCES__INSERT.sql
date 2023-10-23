/*CHANGE*/ 

CREATE OR REPLACE VIEW STAGE.VW_SALESFORCE_INSPECTIFY_APPLIANCES__INSERT AS
WITH CTE AS (
        SELECT NULLIF(t.$1::STRING,'')                           AS Id
        ,NULLIF(t.$2::STRING,'')                                 AS OwnerId
        ,NULLIF(t.$3::STRING,'')                                 AS IsDeleted
        ,NULLIF(t.$4::STRING,'')                                 AS Name
        ,TRY_TO_DATE(NULLIF(t.$5::STRING,''))                    AS CreatedDate
        ,NULLIF(t.$6::STRING,'')                                 AS CreatedById
        ,TRY_TO_DATE(NULLIF(t.$7::STRING,''))                    AS LastModifiedDate
        ,NULLIF(t.$8::STRING,'')                                 AS LastModifiedById
        ,TRY_TO_DATE(NULLIF(t.$9::STRING,''))                    AS SystemModstamp
        ,TRY_TO_DATE(NULLIF(t.$10::STRING,''))                   AS LastActivityDate
        ,TRY_TO_DATE(NULLIF(t.$11::STRING,''))                   AS LastViewedDate
        ,TRY_TO_DATE(NULLIF(t.$12::STRING,''))                   AS LastReferencedDate
        ,TRY_TO_NUMBER(NULLIF(t.$13::STRING,''),18,2)            AS Age__c
        ,NULLIF(t.$14::STRING,'')                                AS Brand__c
        ,NULLIF(t.$15::STRING,'')                                AS externalID__c
        ,NULLIF(t.$16::STRING,'')                                AS Failure_Risk_Score__c
        ,NULLIF(t.$17::STRING,'')                                AS Inspectify_Appliances_Name__c
        ,NULLIF(t.$18::STRING,'')                                AS Inspection_ID__c
        ,TRY_TO_NUMBER(NULLIF(t.$19::STRING,''),18,2)            AS Life_Remaining__c
        ,NULLIF(t.$20::STRING,'')                                AS Model__c
        ,NULLIF(t.$21::STRING,'')                                AS Month_Manufactured__c
        ,NULLIF(t.$22::STRING,'')                                AS Product__c
        ,NULLIF(t.$23::STRING,'')                                AS Serial__c
        ,TRY_TO_NUMBER(NULLIF(t.$24::STRING,''),18,2)            AS Total_Expected_Life__c
        ,TRY_TO_NUMBER(NULLIF(t.$25::STRING,''),18,2)            AS Year_Manufactured__c
                    
        FROM @STAGE.AZSTAGE/SALESFORCE/INSPECTIFY_APPLIANCES/INSPECTIFY_APPLIANCES.csv (file_format => 'STAGE.CSV_FORMAT') AS t
    WHERE Id IS NOT NULL AND Inspection_ID__c IS NOT NULL
)


SELECT Id
    ,Age__c
    ,Brand__c
    ,CreatedDate
    ,CreatedById
    ,externalID__c
    ,Failure_Risk_Score__c
    ,Inspectify_Appliances_Name__c
    ,Inspection_ID__c
    ,IsDeleted
    ,LastActivityDate
    ,LastModifiedById
    ,LastModifiedDate
    ,LastViewedDate
    ,Life_Remaining__c
    ,Model__c
    ,Month_Manufactured__c
    ,Name
    ,OwnerId
    ,Product__c
    ,Serial__c
    ,SystemModstamp
    ,Total_Expected_Life__c
    ,Year_Manufactured__c

    ,CURRENT_TIMESTAMP::timestamp_ntz(9)         AS etl_inserted_date
    ,CURRENT_USER()                              AS etl_inserted_by
    ,TRUE              AS is_current
    FROM CTE

;

/*ROLLBACK*/
SELECT 1;