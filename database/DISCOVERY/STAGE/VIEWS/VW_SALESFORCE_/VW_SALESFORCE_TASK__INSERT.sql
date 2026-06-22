/*CHANGE*/ 

CREATE OR REPLACE VIEW STAGE.VW_SALESFORCE_TASK__INSERT AS
WITH CTE AS (
        SELECT NULLIF(t.$1::STRING,'')                           AS Id
        ,NULLIF(t.$2::STRING,'')                                 AS WhoId
        ,NULLIF(t.$3::STRING,'')                                 AS WhatId
        ,NULLIF(t.$4::STRING,'')                                 AS WhoCount
        ,NULLIF(t.$5::STRING,'')                                 AS WhatCount
        ,NULLIF(t.$6::STRING,'')                                 AS Subject
        ,TRY_TO_DATE(NULLIF(t.$7::STRING,''))                    AS ActivityDate
        ,NULLIF(t.$8::STRING,'')                                 AS Status
        ,NULLIF(t.$9::STRING,'')                                 AS Priority
        ,TRY_TO_BOOLEAN(NULLIF(t.$10::STRING,''))                AS IsHighPriority
        ,NULLIF(t.$11::STRING,'')                                AS OwnerId
        ,NULLIF(t.$12::STRING,'')                                AS Description
        ,TRY_TO_BOOLEAN(NULLIF(t.$13::STRING,''))                AS IsDeleted
        ,NULLIF(t.$14::STRING,'')                                AS AccountId
        ,TRY_TO_BOOLEAN(NULLIF(t.$15::STRING,''))                AS IsClosed
        ,TRY_TO_TIMESTAMP(NULLIF(t.$16::STRING,''))              AS CreatedDate
        ,NULLIF(t.$17::STRING,'')                                AS CreatedById
        ,TRY_TO_TIMESTAMP(NULLIF(t.$18::STRING,''))              AS LastModifiedDate
        ,NULLIF(t.$19::STRING,'')                                AS LastModifiedById
        ,TRY_TO_TIMESTAMP(NULLIF(t.$20::STRING,''))              AS SystemModstamp
        ,TRY_TO_BOOLEAN(NULLIF(t.$21::STRING,''))                AS IsArchived
        ,TRY_TO_NUMBER(NULLIF(t.$22::STRING,''))                 AS CallDurationInSeconds
        ,NULLIF(t.$23::STRING,'')                                AS CallType
        ,NULLIF(t.$24::STRING,'')                                AS CallDisposition
        ,NULLIF(t.$25::STRING,'')                                AS CallObject
        ,TRY_TO_TIMESTAMP(NULLIF(t.$26::STRING,''))              AS ReminderDateTime
        ,TRY_TO_BOOLEAN(NULLIF(t.$27::STRING,''))                AS IsReminderSet
        ,NULLIF(t.$28::STRING,'')                                AS TaskSubtype
        ,TRY_TO_TIMESTAMP(NULLIF(t.$29::STRING,''))              AS CompletedDateTime
        ,NULLIF(t.$30::STRING,'')                                AS Related_Deal_Stage__c
        ,NULLIF(t.$31::STRING,'')                                AS Opportunity__c
        ,TRY_TO_BOOLEAN(NULLIF(t.$32::STRING,''))                AS Created_from_InContact__c
        ,TRY_TO_BOOLEAN(NULLIF(t.$33::STRING,''))                AS Non_Relatable_emails__c
        ,NULLIF(t.$34::STRING,'')                                AS Case__c
        ,NULLIF(t.$35::STRING,'')                                AS Opportunity_Record_Type__c
        ,NULLIF(t.$36::STRING,'')                                AS Opportunity_Stage_Name__c
        ,NULLIF(t.$37::STRING,'')                                AS Case_Origin__c
        ,NULLIF(t.$38::STRING,'')                                AS Type__c
        ,TRY_TO_NUMBER(NULLIF(t.$39::STRING,''))                 AS Call_Attempt_Number__c
        ,NULLIF(t.$40::STRING,'')                                AS Call_Result__c
        ,NULLIF(t.$41::STRING,'')                                AS Rently_Subject__c
        ,NULLIF(t.$42::STRING,'')                                AS Yardi_Property_Code__c
        ,NULLIF(t.$43::STRING,'')                                AS Property_Id__c
        ,NULLIF(t.$44::STRING,'')                                AS Address__c
        ,NULLIF(t.$45::STRING,'')                                AS Inbound_Outbound__c
        ,NULLIF(t.$46::STRING,'')                                AS Contact_Type__c
        -- Start New Additions
        ,NULLIF(t.$47::STRING,'')                                AS Five9AgentExtension__c
        ,NULLIF(t.$48::STRING,'')                                AS Five9AgentName__c
        ,NULLIF(t.$49::STRING,'')                                AS Five9Agent__c
        ,NULLIF(t.$50::STRING,'')                                AS Five9ANI__c
        ,NULLIF(t.$51::STRING,'')                                AS Five9CallType__c
        ,NULLIF(t.$52::STRING,'')                                AS Five9Campaign__c
        ,NULLIF(t.$53::STRING,'')                                AS Five9DistributionMode__c
        ,NULLIF(t.$54::STRING,'')                                AS Five9DNIS__c
        ,NULLIF(t.$55::STRING,'')                                AS Five9EscalatedCallID__c
        ,NULLIF(t.$56::STRING,'')                                AS Five9HandleTime__c
        ,NULLIF(t.$57::STRING,'')                                AS Five9InteractionDuration__c
        ,NULLIF(t.$58::STRING,'')                                AS Five9MediaSubtype__c
        ,NULLIF(t.$59::STRING,'')                                AS Five9Queue__c
        ,NULLIF(t.$60::STRING,'')                                AS Five9SessionID__c
        ,NULLIF(t.$61::STRING,'')                                AS Five9TalkAndHoldTimeInSeconds__c
        ,NULLIF(t.$62::STRING,'')                                AS Five9TaskType__c
        ,NULLIF(t.$63::STRING,'')                                AS Five9WrapTime__c
        ,NULLIF(t.$64::STRING,'')                                AS Five9__Five9SessionID__c
        ,NULLIF(t.$65::STRING,'')                                AS Five9__Five9TaskType__c
        -- Start New Fields
        ,TRY_TO_NUMBER(NULLIF(t.$66::STRING,''))                 AS Application_Fee__c
        ,NULLIF(t.$67::STRING,'')                                AS Concessions_Realtor__c
        ,TRY_TO_DATE(NULLIF(t.$68::STRING,''))                   AS Construction_Cert_Date__c
        ,TRY_TO_BOOLEAN(NULLIF(t.$69::STRING,''))                AS Cover_Photo_Uploaded_to_Listing__c
        ,TRY_TO_BOOLEAN(NULLIF(t.$70::STRING,''))                AS Currently_on_Waitlist__c
        ,NULLIF(t.$71::STRING,'')                                AS hCode__c
        ,NULLIF(t.$72::STRING,'')                                AS Houselens_Reactivation__c
        ,TRY_TO_BOOLEAN(NULLIF(t.$73::STRING,''))                AS ILS_Syndication__c
        ,TRY_TO_BOOLEAN(NULLIF(t.$74::STRING,''))                AS Inventory_Control__c
        ,NULLIF(t.$75::STRING,'')                                AS Kairos_Living_Approval__c
        ,TRY_TO_BOOLEAN(NULLIF(t.$76::STRING,''))                AS KL_Website__c
        ,TRY_TO_BOOLEAN(NULLIF(t.$77::STRING,''))                AS Lawn_Maintenance_Included__c
        ,TRY_TO_BOOLEAN(NULLIF(t.$78::STRING,''))                AS Listing_Preview__c
        ,NULLIF(t.$79::STRING,'')                                AS Market__c
        ,TRY_TO_DATE(NULLIF(t.$80::STRING,''))                   AS Marketing_Certification_Date__c
        ,NULLIF(t.$81::STRING,'')                                AS Marketing_Photo_Source__c
        ,TRY_TO_DATE(NULLIF(t.$82::STRING,''))                   AS Original_Rent_Ready_Date__c
        ,TRY_TO_DATE(NULLIF(t.$83::STRING,''))                   AS Photo_Order_Date_if_pending__c
        ,TRY_TO_BOOLEAN(NULLIF(t.$84::STRING,''))                AS Price_Verified_and_Updated__c
        ,NULLIF(t.$85::STRING,'')                                AS Property_Address_City_State__c
        ,TRY_TO_NUMBER(NULLIF(t.$86::STRING,''))                 AS Rent_Amount__c
        ,TRY_TO_DATE(NULLIF(t.$87::STRING,''))                   AS Rent_Updated_On__c
        ,TRY_TO_DATE(NULLIF(t.$88::STRING,''))                   AS Rently_Activation_Self_Showing_Date__c
        ,NULLIF(t.$89::STRING,'')                                AS ToG_Agent__c
        ,NULLIF(t.$90::STRING,'')                                AS ToG_Type__c
        ,TRY_TO_BOOLEAN(NULLIF(t.$91::STRING,''))                AS Uncheck_Autocorrect_Address_Verify_Coo__c
        ,NULLIF(t.$92::STRING,'')                                AS UNIQUE_LISTING_DESCRIPTION__c
        ,TRY_TO_BOOLEAN(NULLIF(t.$93::STRING,''))                AS Update_Listing_Description_Remove_Com__c
        ,TRY_TO_BOOLEAN(NULLIF(t.$94::STRING,''))                AS Upload_Listing_Photos__c
        ,TRY_TO_BOOLEAN(NULLIF(t.$95::STRING,''))                AS Virtual_Tour__c
        ,TRY_TO_DATE(NULLIF(t.$96::STRING,''))                   AS Waitlist_Activation__c
        ,NULLIF(t.$97::STRING,'')                                AS Work_Order__c
        -- End New Fields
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
    ,Type__c
    ,Call_Attempt_Number__c
    ,Call_Result__c
    ,Rently_Subject__c
    ,Yardi_Property_Code__c
    ,Property_Id__c
    ,Address__c
    ,Inbound_Outbound__c
    ,Contact_Type__c
    -- Start new fields
    ,Five9AgentExtension__c
    ,Five9AgentName__c
    ,Five9Agent__c
    ,Five9ANI__c
    ,Five9CallType__c
    ,Five9Campaign__c
    ,Five9DistributionMode__c
    ,Five9DNIS__c
    ,Five9EscalatedCallID__c
    ,Five9HandleTime__c
    ,Five9InteractionDuration__c
    ,Five9MediaSubtype__c
    ,Five9Queue__c
    ,Five9SessionID__c
    ,Five9TalkAndHoldTimeInSeconds__c
    ,Five9TaskType__c
    ,Five9WrapTime__c
    ,Five9__Five9SessionID__c
    ,Five9__Five9TaskType__c
    -- End new fields
    -- Start new fields
    ,Application_Fee__c
    ,Concessions_Realtor__c
    ,Construction_Cert_Date__c
    ,Cover_Photo_Uploaded_to_Listing__c
    ,Currently_on_Waitlist__c
    ,hCode__c
    ,Houselens_Reactivation__c
    ,ILS_Syndication__c
    ,Inventory_Control__c
    ,Kairos_Living_Approval__c
    ,KL_Website__c
    ,Lawn_Maintenance_Included__c
    ,Listing_Preview__c
    ,Market__c
    ,Marketing_Certification_Date__c
    ,Marketing_Photo_Source__c
    ,Original_Rent_Ready_Date__c
    ,Photo_Order_Date_if_pending__c
    ,Price_Verified_and_Updated__c
    ,Property_Address_City_State__c
    ,Rent_Amount__c
    ,Rent_Updated_On__c
    ,Rently_Activation_Self_Showing_Date__c
    ,ToG_Agent__c
    ,ToG_Type__c
    ,Uncheck_Autocorrect_Address_Verify_Coo__c
    ,UNIQUE_LISTING_DESCRIPTION__c
    ,Update_Listing_Description_Remove_Com__c
    ,Upload_Listing_Photos__c
    ,Virtual_Tour__c
    ,Waitlist_Activation__c
    ,Work_Order__c
    -- End new fields
    ,CURRENT_TIMESTAMP::timestamp_ntz(9)         AS etl_inserted_date
    ,CURRENT_USER()                              AS etl_inserted_by
    ,TRUE              AS is_current
    FROM CTE

;

/*ROLLBACK*/
SELECT 1;