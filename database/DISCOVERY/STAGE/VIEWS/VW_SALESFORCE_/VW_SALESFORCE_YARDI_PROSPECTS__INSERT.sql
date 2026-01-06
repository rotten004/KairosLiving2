/*CHANGE*/ 
CREATE OR REPLACE VIEW STAGE.VW_SALESFORCE_YARDI_PROSPECTS__INSERT AS
WITH CTE AS (
    SELECT NULLIF(t.$1::STRING,'')                                      AS Id
          ,TRY_TO_TIMESTAMP(NULLIF(t.$2::STRING,''))                    AS Application_Date__c
          ,TRY_TO_TIMESTAMP(NULLIF(t.$3::STRING,''))                    AS Approval_Date__c
          ,TRY_TO_TIMESTAMP(NULLIF(t.$4::STRING,''))                    AS Canceled_Date__c
          ,UTILITY.FN_PHONE_NUMBER_TO_NUMERIC(NULLIF(t.$5::STRING,''))  AS Cell_Phone__c
          ,NULLIF(t.$6::STRING,'')                                      AS CreatedById
          ,TRY_TO_TIMESTAMP(NULLIF(t.$7::STRING,''))                    AS CreatedDate
          ,TRY_TO_TIMESTAMP(NULLIF(t.$8::STRING,''))                    AS Denied_Date__c
          ,NULLIF(t.$9::STRING,'')                                      AS Guest_Card_Status__c
          ,NULLIF(t.$10::STRING,'')                                     AS Email__c
          ,UTILITY.FN_PHONE_NUMBER_TO_NUMERIC(NULLIF(t.$11::STRING,'')) AS Home_Phone__c
          ,TRY_TO_BOOLEAN(NULLIF(t.$12::STRING,''))                     AS IsDeleted
          ,TRY_TO_BOOLEAN(NULLIF(t.$13::STRING,''))                     AS Is_Primary_Applicant__c
          ,TRY_TO_TIMESTAMP(NULLIF(t.$14::STRING,''))                   AS LastActivityDate
          ,TRY_TO_TIMESTAMP(NULLIF(t.$15::STRING,''))                   AS LastModifiedDate
          ,NULLIF(t.$16::STRING,'')                                     AS LastModifiedById
          ,TRY_TO_TIMESTAMP(NULLIF(t.$17::STRING,''))                   AS LastReferencedDate
          ,TRY_TO_TIMESTAMP(NULLIF(t.$18::STRING,''))                   AS LastViewedDate
          ,NULLIF(t.$19::STRING,'')                                     AS Last_Yardi_Contact_Note__c
          ,NULLIF(t.$20::STRING,'')                                     AS Lead__c
          ,NULLIF(t.$21::STRING,'')                                     AS Name
          ,UTILITY.FN_PHONE_NUMBER_TO_NUMERIC(NULLIF(t.$22::STRING,'')) AS Other_Phone__c
          ,NULLIF(t.$23::STRING,'')                                     AS OwnerId
          ,NULLIF(t.$24::STRING,'')                                     AS Selected_Property_Address__c
          ,NULLIF(t.$25::STRING,'')                                     AS Selected_Property_Code__c
          ,TRY_TO_TIMESTAMP(NULLIF(t.$26::STRING,''))                   AS SystemModstamp
          ,NULLIF(t.$27::STRING,'')                                     AS Yardi_Property__c
          ,NULLIF(t.$28::STRING,'')                                     AS Yardi_Prospect_Code__c
          ,NULLIF(t.$29::STRING,'')                                     AS Yardi_Prospect_URL__c
          ,NULLIF(t.$30::STRING,'')                                     AS Prospect_Name__c
          -- Begin New Fields
          ,NULLIF(t.$31::STRING,'')                                     AS Findigs_Applicant_Email__c
          ,NULLIF(t.$32::STRING,'')                                     AS Findigs_Applicant_Phone_Number__c
          ,NULLIF(t.$33::STRING,'')                                     AS Findigs_Applicant_Status__c
          ,NULLIF(t.$34::STRING,'')                                     AS Findigs_Application_Link__c
          ,NULLIF(t.$35::STRING,'')                                     AS Findigs_Group_Status__c
          ,TRY_TO_TIMESTAMP(NULLIF(t.$36::STRING,''))                   AS Findigs_Group_Submitted_At__c
          ,NULLIF(t.$37::STRING,'')                                     AS Findigs_Group_Workflow_Status__c
          ,TRY_TO_TIMESTAMP(NULLIF(t.$38::STRING,''))                   AS Findigs_Group_Workflow_Status_At__c
          ,NULLIF(t.$39::STRING,'')                                     AS Findigs_Group_Review_URL__c
      FROM @STAGE.AZSTAGE/SALESFORCE/YARDI_PROSPECTS/YARDI_PROSPECTS.csv (file_format => 'STAGE.CSV_FORMAT') AS t
     WHERE Id IS NOT NULL AND Email__c IS NOT NULL
)
SELECT Id
      ,UPPER(Email__c) AS Email__c
      ,Application_Date__c
      ,Approval_Date__c
      ,Canceled_Date__c
      ,Cell_Phone__c
      ,CreatedById
      ,CreatedDate
      ,Denied_Date__c
      ,Guest_Card_Status__c
      ,Home_Phone__c
      ,IsDeleted
      ,Is_Primary_Applicant__c
      ,LastActivityDate
      ,LastModifiedDate
      ,LastModifiedById
      ,LastReferencedDate
      ,LastViewedDate
      ,Last_Yardi_Contact_Note__c
      ,Lead__c
      ,Name
      ,Other_Phone__c
      ,OwnerId
      ,Selected_Property_Address__c
      ,Selected_Property_Code__c
      ,SystemModstamp
      ,Yardi_Property__c
      ,Yardi_Prospect_Code__c
      ,Yardi_Prospect_URL__c
      ,Prospect_Name__c
      -- Begin New Fields
        ,Findigs_Applicant_Email__c
        ,Findigs_Applicant_Phone_Number__c
        ,Findigs_Applicant_Status__c
        ,Findigs_Application_Link__c
        ,Findigs_Group_Status__c
        ,Findigs_Group_Submitted_At__c
        ,Findigs_Group_Workflow_Status__c
        ,Findigs_Group_Workflow_Status_At__c
        ,Findigs_Group_Review_URL__c
     -- End New Fields
      ,CURRENT_TIMESTAMP::timestamp_ntz(9)          AS etl_inserted_date
      ,CURRENT_USER()                               AS etl_inserted_by
      ,TRUE                                         AS is_current
  FROM CTE
       QUALIFY ROW_NUMBER() OVER (PARTITION BY Email__c ORDER BY ID DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_SALESFORCE_YARDI_PROSPECTS__INSERT;