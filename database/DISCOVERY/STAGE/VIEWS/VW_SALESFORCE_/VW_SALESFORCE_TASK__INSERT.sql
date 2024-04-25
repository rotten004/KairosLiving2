/*CHANGE*/ 

CREATE OR REPLACE VIEW STAGE.VW_SALESFORCE_TASK__INSERT AS
WITH CTE AS (
        SELECT NULLIF(t.$1::STRING,'')                           AS Id
        ,NULLIF(t.$2::STRING,'')                                 AS WhoId
        ,NULLIF(t.$3::STRING,'')                                 AS WhatId
        ,NULLIF(t.$4::STRING,'')                                 AS WhoCount
        ,NULLIF(t.$5::STRING,'')                                 AS WhatCount
        ,NULLIF(t.$6::STRING,'')                                 AS Subject
        ,NULLIF(t.$7::STRING,'')                                 AS ActivityDate
        ,NULLIF(t.$8::STRING,'')                                 AS Status
        ,NULLIF(t.$9::STRING,'')                                 AS Priority
        ,NULLIF(t.$10::STRING,'')                                AS IsHighPriority
        ,NULLIF(t.$11::STRING,'')                                AS OwnerId
        ,NULLIF(t.$12::STRING,'')                                AS Description
        ,NULLIF(t.$13::STRING,'')                                AS IsDeleted
        ,NULLIF(t.$14::STRING,'')                                AS AccountId
        ,NULLIF(t.$15::STRING,'')                                AS IsClosed
        ,NULLIF(t.$16::STRING,'')                                AS CreatedDate
        ,NULLIF(t.$17::STRING,'')                                AS CreatedById
        ,NULLIF(t.$18::STRING,'')                                AS LastModifiedDate
        ,NULLIF(t.$19::STRING,'')                                AS LastModifiedById
        ,NULLIF(t.$20::STRING,'')                                AS SystemModstamp
        ,NULLIF(t.$21::STRING,'')                                AS IsArchived
        ,NULLIF(t.$22::STRING,'')                                AS CallDurationInSeconds
        ,NULLIF(t.$23::STRING,'')                                AS CallType
        ,NULLIF(t.$24::STRING,'')                                AS CallDisposition
        ,NULLIF(t.$25::STRING,'')                                AS CallObject
        ,NULLIF(t.$26::STRING,'')                                AS ReminderDateTime
        ,NULLIF(t.$27::STRING,'')                                AS IsReminderSet
--        ,NULLIF(t.$28::STRING,'')                                AS RecurrenceActivityId
--        ,NULLIF(t.$29::STRING,'')                                AS IsRecurrence
--        ,NULLIF(t.$30::STRING,'')                                AS RecurrenceStartDateOnly
--        ,NULLIF(t.$31::STRING,'')                                AS RecurrenceEndDateOnly
--        ,NULLIF(t.$32::STRING,'')                                AS RecurrenceTimeZoneSidKey
--        ,NULLIF(t.$33::STRING,'')                                AS RecurrenceType
--        ,NULLIF(t.$34::STRING,'')                                AS RecurrenceInterval
--        ,NULLIF(t.$35::STRING,'')                                AS RecurrenceDayOfWeekMask
--        ,NULLIF(t.$36::STRING,'')                                AS RecurrenceDayOfMonth
--        ,NULLIF(t.$37::STRING,'')                                AS RecurrenceInstance
--        ,NULLIF(t.$38::STRING,'')                                AS RecurrenceMonthOfYear
--        ,NULLIF(t.$39::STRING,'')                                AS RecurrenceRegeneratedType
        ,NULLIF(t.$28::STRING,'')                                AS TaskSubtype
        ,NULLIF(t.$29::STRING,'')                                AS CompletedDateTime
        ,NULLIF(t.$30::STRING,'')                                AS Related_Deal_Stage__c
        ,NULLIF(t.$31::STRING,'')                                AS Opportunity__c
        ,NULLIF(t.$32::STRING,'')                                AS Created_from_InContact__c
        ,NULLIF(t.$33::STRING,'')                                AS Non_Relatable_emails__c
        ,NULLIF(t.$34::STRING,'')                                AS Case__c
        ,NULLIF(t.$35::STRING,'')                                AS Opportunity_Record_Type__c
        ,NULLIF(t.$36::STRING,'')                                AS Opportunity_Stage_Name__c
        ,NULLIF(t.$37::STRING,'')                                AS Case_Origin__c
        -- Start New Additions
        ,NULLIF(t.$38::STRING,'')                                AS Type__c
        ,TRY_TO_NUMBER(NULLIF(t.$39::STRING,''))                 AS Call_Attempt_Number__c
        ,NULLIF(t.$40::STRING,'')                                AS Call_Result__c
        ,NULLIF(t.$41::STRING,'')                                AS Rently_Subject__c
        ,NULLIF(t.$42::STRING,'')                                AS Yardi_Property_Code__c
    FROM @STAGE.AZSTAGE/SALESFORCE/TASK/TASK.csv (file_format => 'STAGE.CSV_FORMAT') AS t
    WHERE Id IS NOT NULL
)


SELECT Id
    ,WhoId
    ,WhatId
    ,WhoCount
    ,WhatCount
    ,Subject
    ,ActivityDate
    ,Status
    ,Priority
    ,IsHighPriority
    ,OwnerId
    ,Description
    ,IsDeleted
    ,AccountId
    ,IsClosed
    ,CreatedDate
    ,CreatedById
    ,LastModifiedDate
    ,LastModifiedById
    ,SystemModstamp
    ,IsArchived
    ,CallDurationInSeconds
    ,CallType
    ,CallDisposition
    ,CallObject
    ,ReminderDateTime
    ,IsReminderSet
--    ,RecurrenceActivityId
--    ,IsRecurrence
--    ,RecurrenceStartDateOnly
--    ,RecurrenceEndDateOnly
--    ,RecurrenceTimeZoneSidKey
--    ,RecurrenceType
--    ,RecurrenceInterval
--    ,RecurrenceDayOfWeekMask
--    ,RecurrenceDayOfMonth
--    ,RecurrenceInstance
--    ,RecurrenceMonthOfYear
--    ,RecurrenceRegeneratedType
    ,TaskSubtype
    ,CompletedDateTime
    ,Related_Deal_Stage__c
    ,Opportunity__c
    ,Created_from_InContact__c
    ,Non_Relatable_emails__c
    ,Case__c
    ,Opportunity_Record_Type__c
    ,Opportunity_Stage_Name__c
    ,Case_Origin__c
    -- Start new fields
    ,Type__c
    ,Call_Attempt_Number__c
    ,Call_Result__c
    ,Rently_Subject__c
    ,Yardi_Property_Code__c
    -- End new fields
    ,CURRENT_TIMESTAMP::timestamp_ntz(9)         AS etl_inserted_date
    ,CURRENT_USER()                              AS etl_inserted_by
    ,TRUE              AS is_current
    FROM CTE

;

/*ROLLBACK*/
SELECT 1;