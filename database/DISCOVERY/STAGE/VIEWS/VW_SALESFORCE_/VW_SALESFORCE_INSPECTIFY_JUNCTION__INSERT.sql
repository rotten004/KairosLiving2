/*CHANGE*/
CREATE OR REPLACE VIEW STAGE.VW_SALESFORCE_INSPECTIFY_JUNCTION__INSERT AS
WITH CTE AS (
        SELECT NULLIF(t.$1::STRING,'')                           AS Id
        ,NULLIF(t.$2::STRING,'')                                 AS OwnerId
        ,NULLIF(t.$3::STRING,'')                                 AS IsDeleted
        ,NULLIF(t.$4::STRING,'')                                 AS Name
        ,NULLIF(t.$5::STRING,'')                                 AS CreatedDate
        ,NULLIF(t.$6::STRING,'')                                 AS CreatedById
        ,NULLIF(t.$7::STRING,'')                                 AS LastModifiedDate
        ,NULLIF(t.$8::STRING,'')                                 AS LastModifiedById
        ,NULLIF(t.$9::STRING,'')                                 AS SystemModstamp
        ,NULLIF(t.$10::STRING,'')                                AS LastViewedDate
        ,NULLIF(t.$11::STRING,'')                                AS LastReferencedDate
        ,NULLIF(t.$12::STRING,'')                                AS externalID__c
        ,NULLIF(t.$13::STRING,'')                                AS Inspectify_Appliances__c
        ,NULLIF(t.$14::STRING,'')                                AS Inspection__c

        FROM @STAGE.AZSTAGE/SALESFORCE/INSPECTIFY_JUNCTION/INSPECTIFY_JUNCTION.csv (file_format => 'STAGE.CSV_FORMAT') AS t
    WHERE Id IS NOT NULL AND Name is not null
)


SELECT 
    CreatedDate
    ,CreatedById
    ,externalID__c
    ,Id
    ,Inspectify_Appliances__c
    ,Inspection__c
    ,IsDeleted
    ,LastModifiedById
    ,LastModifiedDate
    ,LastReferencedDate
    ,LastViewedDate
    ,Name
    ,OwnerId
    ,SystemModstamp

    ,CURRENT_TIMESTAMP::timestamp_ntz(9)         AS etl_inserted_date
    ,CURRENT_USER()                              AS etl_inserted_by
    ,TRUE                                        AS is_current
    FROM CTE

;

/*ROLLBACK*/
SELECT 1;