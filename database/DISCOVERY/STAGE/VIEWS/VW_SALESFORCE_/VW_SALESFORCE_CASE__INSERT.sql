/*CHANGE*/ 

CREATE OR REPLACE VIEW STAGE.VW_SALESFORCE_CASE__INSERT AS
WITH CTE AS (
        SELECT NULLIF(t.$1::STRING,'')                           AS Id
        ,NULLIF(t.$2::STRING,'')                                 AS IsDeleted
--        ,NULLIF(t.$3::STRING,'')                                AS MasterRecordId
        ,NULLIF(t.$3::STRING,'')                                 AS CaseNumber
        ,NULLIF(t.$4::STRING,'')                                 AS ContactId
        ,NULLIF(t.$5::STRING,'')                                 AS AccountId
        ,NULLIF(t.$6::STRING,'')                                 AS SourceId
        ,NULLIF(t.$7::STRING,'')                                 AS ParentId
        ,NULLIF(t.$8::STRING,'')                                 AS SuppliedName
        ,NULLIF(t.$9::STRING,'')                                 AS SuppliedEmail
        ,NULLIF(t.$10::STRING,'')                                AS SuppliedPhone
        ,NULLIF(t.$11::STRING,'')                                AS SuppliedCompany
        ,NULLIF(t.$12::STRING,'')                                AS Type
        ,NULLIF(t.$13::STRING,'')                                AS Status
        ,NULLIF(t.$14::STRING,'')                                AS Reason
        ,NULLIF(t.$15::STRING,'')                                AS Origin
        ,NULLIF(t.$16::STRING,'')                                AS Language
        ,NULLIF(t.$17::STRING,'')                                AS Subject
        ,NULLIF(t.$18::STRING,'')                                AS Priority
        ,NULLIF(t.$19::STRING,'')                                AS Description
        ,NULLIF(t.$20::STRING,'')                                AS IsClosed
        ,NULLIF(t.$21::STRING,'')                                AS ClosedDate
        ,NULLIF(t.$22::STRING,'')                                AS IsEscalated
        ,NULLIF(t.$23::STRING,'')                                AS OwnerId
        ,NULLIF(t.$24::STRING,'')                                AS CreatedDate
        ,NULLIF(t.$25::STRING,'')                                AS CreatedById
        ,NULLIF(t.$26::STRING,'')                                AS LastModifiedDate
        ,NULLIF(t.$27::STRING,'')                                AS LastModifiedById
        ,NULLIF(t.$28::STRING,'')                                AS SystemModstamp
        ,NULLIF(t.$29::STRING,'')                                AS ContactPhone
        ,NULLIF(t.$30::STRING,'')                                AS ContactMobile
        ,NULLIF(t.$31::STRING,'')                                AS ContactEmail
        ,NULLIF(t.$32::STRING,'')                                AS ContactFax
        ,NULLIF(t.$33::STRING,'')                                AS Comments
        ,NULLIF(t.$34::STRING,'')                                AS LastViewedDate
        ,NULLIF(t.$35::STRING,'')                                AS LastReferencedDate
        ,NULLIF(t.$36::STRING,'')                                AS Opportunity__c
        ,NULLIF(t.$37::STRING,'')                                AS Case_formula__c
    FROM @STAGE.AZSTAGE/SALESFORCE/CASE/CASE.csv (file_format => 'STAGE.CSV_FORMAT') AS t
    WHERE Id IS NOT NULL 
)


SELECT Id
    ,IsDeleted
--    ,MasterRecordId
    ,CaseNumber
    ,ContactId
    ,AccountId
    ,SourceId
    ,ParentId
    ,SuppliedName
    ,SuppliedEmail
    ,SuppliedPhone
    ,SuppliedCompany
    ,Type
    ,Status
    ,Reason
    ,Origin
    ,Language
    ,Subject
    ,Priority
    ,Description
    ,IsClosed
    ,ClosedDate
    ,IsEscalated
    ,OwnerId
    ,CreatedDate
    ,CreatedById
    ,LastModifiedDate
    ,LastModifiedById
    ,SystemModstamp
    ,ContactPhone
    ,ContactMobile
    ,ContactEmail
    ,ContactFax
    ,Comments
    ,LastViewedDate
    ,LastReferencedDate
    ,Opportunity__c
    ,Case_formula__c
    ,CURRENT_TIMESTAMP::timestamp_ntz(9)         AS etl_inserted_date
    ,CURRENT_USER()                              AS etl_inserted_by
    ,TRUE              AS is_current
    FROM CTE

;

/*ROLLBACK*/
SELECT 1;