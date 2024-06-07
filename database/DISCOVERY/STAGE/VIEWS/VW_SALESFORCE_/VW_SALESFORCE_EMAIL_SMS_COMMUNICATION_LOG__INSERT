/*CHANGE*/ 
CREATE OR REPLACE VIEW STAGE.VW_SALESFORCE_EMAIL_SMS_COMMUNICATION_LOG__INSERT AS
WITH CTE AS (
        SELECT NULLIF(t.$1::STRING,'')                           AS Id
        ,NULLIF(t.$2::STRING,'')                                 AS OwnerId
        ,TRY_TO_BOOLEAN(NULLIF(t.$3::STRING,''))                 AS IsDeleted
        ,NULLIF(t.$4::STRING,'')                                 AS Name
        ,TRY_TO_TIMESTAMP(NULLIF(t.$5::STRING,''))               AS CreatedDate
        ,NULLIF(t.$6::STRING,'')                                 AS CreatedById
        ,TRY_TO_TIMESTAMP(NULLIF(t.$7::STRING,''))               AS LastModifiedDate
        ,NULLIF(t.$8::STRING,'')                                 AS LastModifiedById
        ,NULLIF(t.$9::STRING,'')                                 AS SystemModStamp
        ,NULLIF(t.$10::STRING,'')                                AS CommunicationType__c
        ,NULLIF(t.$11::STRING,'')                                AS Email_Message_Content__c
        ,NULLIF(t.$12::STRING,'')                                AS Email_Subject__c
        ,NULLIF(t.$13::STRING,'')                                AS From_Address__c
        ,NULLIF(t.$14::STRING,'')                                AS Related_To_Object__c
        ,NULLIF(t.$15::STRING,'')                                AS Related_To__c
        ,TRY_TO_BOOLEAN(NULLIF(t.$16::STRING,''))                AS Sent__c
        ,NULLIF(t.$17::STRING,'')                                AS SMS_Message_Content__c
        ,TRY_TO_TIMESTAMP(NULLIF(t.$18::STRING,''))              AS Timestamp__c
        ,NULLIF(t.$19::STRING,'')                                AS To_Address__c
        ,NULLIF(t.$20::STRING,'')                                AS Triggering_Event__c
        
    FROM @STAGE.AZSTAGE/SALESFORCE/EMAIL_SMS_COMMUNICATION_LOG/EMAIL_SMS_COMMUNICATION_LOG.csv (file_format => 'STAGE.CSV_FORMAT') AS t
    WHERE Id IS NOT NULL 
)

SELECT Id
    ,OwnerId
    ,IsDeleted
    ,Name
    ,CreatedDate
    ,CreatedById
    ,LastModifiedDate
    ,LastModifiedById
    ,SystemModStamp
    ,CommunicationType__c
    ,Email_Message_Content__c
    ,Email_Subject__c
    ,From_Address__c
    ,Related_To_Object__c
    ,Related_To__c
    ,Sent__c
    ,SMS_Message_Content__c
    ,Timestamp__c
    ,To_Address__c
    ,Triggering_Event__c
    ,CURRENT_TIMESTAMP::timestamp_ntz(9)         AS ETL_INSERTED_DATE
    ,CURRENT_USER()                              AS ETL_INSERTED_BY
    ,TRUE                                        AS IS_CURRENT
    FROM CTE
;

/*ROLLBACK*/
SELECT 1;