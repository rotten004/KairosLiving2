/*CHANGE*/ 

CREATE OR REPLACE VIEW STAGE.VW_SALESFORCE_HOMES_APPENDIX__INSERT AS
WITH CTE AS (
        SELECT NULLIF(t.$1::STRING,'')                           AS Id
        ,NULLIF(t.$2::STRING,'')                                 AS Address__c
        ,NULLIF(t.$3::STRING,'')                                 AS Amendments__c
        ,NULLIF(t.$4::STRING,'')                                 AS Amdmts_Document_Upload_Time_Stamp__c
        ,NULLIF(t.$5::STRING,'')                                 AS Document_Upload_Time_Stamp__c
        ,NULLIF(t.$6::STRING,'')                                 AS Final_Title_Document_Upload_Time_Stamp__c
        ,NULLIF(t.$7::STRING,'')                                 AS Final_Title_Policy__c
        ,NULLIF(t.$8::STRING,'')                                 AS Home_Closing_Date__c
        ,NULLIF(t.$9::STRING,'')                                 AS Home_Closing_Status__c
        ,NULLIF(t.$10::STRING,'')                                AS LastModifiedDate
        ,NULLIF(t.$11::STRING,'')                                AS Name
        ,NULLIF(t.$12::STRING,'')                                AS HUD__c
        ,NULLIF(t.$13::STRING,'')                                AS HUD_Document_Upload_Time_Stamp__c
        ,NULLIF(t.$14::STRING,'')                                AS Opportunity_Closing_Date__c
        ,NULLIF(t.$15::STRING,'')                                AS Opportunity_Name__c
        ,NULLIF(t.$16::STRING,'')                                AS Opportunity_Stage__c
        ,NULLIF(t.$17::STRING,'')                                AS OwnerID
        ,NULLIF(t.$18::STRING,'')                                AS PSA__c
        ,NULLIF(t.$19::STRING,'')                                AS PSA_Document_Upload_Time_Stamp__c
        ,NULLIF(t.$20::STRING,'')                                AS Recorded_Dee_Document_Upload_Time_Stamp__c
        ,NULLIF(t.$21::STRING,'')                                AS Recorded_Deed__c
        ,NULLIF(t.$22::STRING,'')                                AS State__c
        ,NULLIF(t.$23::STRING,'')                                AS Surveys__c
        ,NULLIF(t.$24::STRING,'')                                AS Surveys_Document_Upload_Time_Stamp__c
        ,NULLIF(t.$25::STRING,'')                                AS Opp_Owner__c
        ,NULLIF(t.$26::STRING,'')                                AS Transaction_Coordinator__c
        ,NULLIF(t.$27::STRING,'')                                AS Mark_Up__c
        ,NULLIF(t.$28::STRING,'')                                AS Mark_Up_Upload_Timestamp__c
        
        FROM @STAGE.AZSTAGE/SALESFORCE/HOMES_APPENDIX/HOMES_APPENDIX.csv (file_format => 'STAGE.CSV_FORMAT') AS t
    WHERE Id IS NOT NULL AND Name is not null
)


SELECT Id
    ,Address__c
    ,Amendments__c
    ,Amdmts_Document_Upload_Time_Stamp__c
    ,Document_Upload_Time_Stamp__c
    ,Final_Title_Document_Upload_Time_Stamp__c
    ,Final_Title_Policy__c
    ,Home_Closing_Date__c
    ,Home_Closing_Status__c
    ,LastModifiedDate
    ,Name
    ,HUD__c
    ,HUD_Document_Upload_Time_Stamp__c
    ,Opportunity_Closing_Date__c
    ,Opportunity_Name__c
    ,Opportunity_Stage__c
    ,Opp_Owner__c
    ,OwnerID
    ,PSA__c
    ,PSA_Document_Upload_Time_Stamp__c
    ,Recorded_Dee_Document_Upload_Time_Stamp__c
    ,Recorded_Deed__c
    ,State__c
    ,Surveys__c
    ,Surveys_Document_Upload_Time_Stamp__c
    ,Transaction_Coordinator__c
    ,Mark_Up__c
    ,Mark_Up_Upload_Timestamp__c
    
    ,CURRENT_TIMESTAMP::timestamp_ntz(9)         AS etl_inserted_date
    ,CURRENT_USER()                              AS etl_inserted_by
    ,TRUE                                        AS is_current
    FROM CTE

;

/*ROLLBACK*/
SELECT 1;