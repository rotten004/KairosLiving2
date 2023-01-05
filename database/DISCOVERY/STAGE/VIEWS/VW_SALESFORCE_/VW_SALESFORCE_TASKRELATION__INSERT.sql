/*CHANGE*/ 

CREATE OR REPLACE VIEW STAGE.VW_SALESFORCE_TASKRELATION__INSERT AS
WITH CTE AS (
        SELECT NULLIF(t.$1::STRING,'')                           AS Id
        ,NULLIF(t.$2::STRING,'')                                 AS RelationId
        ,NULLIF(t.$3::STRING,'')                                 AS TaskId
        ,NULLIF(t.$4::STRING,'')                                 AS IsWhat
        ,NULLIF(t.$5::STRING,'')                                 AS AccountId
        ,NULLIF(t.$6::STRING,'')                                 AS CreatedDate
        ,NULLIF(t.$7::STRING,'')                                 AS CreatedById
        ,NULLIF(t.$8::STRING,'')                                 AS LastModifiedDate
        ,NULLIF(t.$9::STRING,'')                                 AS LastModifiedById
        ,NULLIF(t.$10::STRING,'')                                AS SystemModstamp
        ,NULLIF(t.$11::STRING,'')                                AS IsDeleted
    FROM @STAGE.AZSTAGE/SALESFORCE/TASKRELATION/TASKRELATION.csv (file_format => 'STAGE.CSV_FORMAT') AS t
    WHERE Id IS NOT NULL
)


SELECT Id
    ,RelationId
    ,TaskId
    ,IsWhat
    ,AccountId
    ,CreatedDate
    ,CreatedById
    ,LastModifiedDate
    ,LastModifiedById
    ,SystemModstamp
    ,IsDeleted
    ,CURRENT_TIMESTAMP::timestamp_ntz(9)         AS etl_inserted_date
    ,CURRENT_USER()                              AS etl_inserted_by
    ,TRUE              AS is_current
FROM CTE
;

/*ROLLBACK*/
SELECT 1;