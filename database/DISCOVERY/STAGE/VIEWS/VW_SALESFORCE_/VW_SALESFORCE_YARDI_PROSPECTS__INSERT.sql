/*CHANGE*/ 
CREATE OR REPLACE VIEW STAGE.VW_SALESFORCE_YARDI_PROSPECTS__INSERT AS
WITH CTE AS (
    SELECT NULLIF(t.$1::STRING,'')                                      AS Id
          ,TRY_TO_TIMESTAMP(NULLIF(t.$2::STRING,''))                    AS Application_Date
          ,TRY_TO_TIMESTAMP(NULLIF(t.$3::STRING,''))                    AS Approval_Date
          ,TRY_TO_TIMESTAMP(NULLIF(t.$4::STRING,''))                    AS Canceled_Date
          ,UTILITY.FN_PHONE_NUMBER_TO_NUMERIC(NULLIF(t.$5::STRING,''))  AS Cell_Phone
          ,NULLIF(t.$6::STRING,'')                                      AS CreatedById
          ,TRY_TO_TIMESTAMP(NULLIF(t.$7::STRING,''))                    AS CreatedDate
          ,TRY_TO_TIMESTAMP(NULLIF(t.$8::STRING,''))                    AS Denied_Date
          ,NULLIF(t.$9::STRING,'')                                      AS Guest_Card_Status
          ,NULLIF(t.$10::STRING,'')                                     AS Email
          ,UTILITY.FN_PHONE_NUMBER_TO_NUMERIC(NULLIF(t.$11::STRING,'')) AS Home_Phone
          ,TRY_TO_BOOLEAN(NULLIF(t.$12::STRING,''))                     AS IsDeleted
          ,TRY_TO_BOOLEAN(NULLIF(t.$13::STRING,''))                     AS Is_Primary_Applicant
          ,TRY_TO_TIMESTAMP(NULLIF(t.$14::STRING,''))                   AS LastActivityDate
          ,TRY_TO_TIMESTAMP(NULLIF(t.$15::STRING,''))                   AS LastModifiedDate
          ,NULLIF(t.$16::STRING,'')                                     AS LastModifiedById
          ,TRY_TO_TIMESTAMP(NULLIF(t.$17::STRING,''))                   AS LastReferencedDate
          ,TRY_TO_TIMESTAMP(NULLIF(t.$18::STRING,''))                   AS LastViewedDate
          ,NULLIF(t.$19::STRING,'')                                     AS Last_Yardi_Contact_Note
          ,NULLIF(t.$20::STRING,'')                                     AS Lead
          ,NULLIF(t.$21::STRING,'')                                     AS Name
          ,UTILITY.FN_PHONE_NUMBER_TO_NUMERIC(NULLIF(t.$22::STRING,'')) AS Other_Phone
          ,NULLIF(t.$23::STRING,'')                                     AS OwnerId
          ,NULLIF(t.$24::STRING,'')                                     AS Selected_Property_Address
          ,NULLIF(t.$25::STRING,'')                                     AS Selected_Property_Code
          ,TRY_TO_TIMESTAMP(NULLIF(t.$26::STRING,''))                   AS SystemModstamp
          ,NULLIF(t.$27::STRING,'')                                     AS Yardi_Property
          ,NULLIF(t.$28::STRING,'')                                     AS Yardi_Prospect_Code
      FROM @STAGE.AZSTAGE/SALESFORCE/YARDI_PROSPECTS/YARDI_PROSPECTS.csv (file_format => 'STAGE.CSV_FORMAT') AS t
     WHERE Id IS NOT NULL AND Email IS NOT NULL
)
SELECT Id
      ,UPPER(Email)                                 AS Prospect_Key 
      ,Application_Date
      ,Approval_Date
      ,Canceled_Date
      ,Cell_Phone
      ,CreatedById
      ,CreatedDate
      ,Denied_Date
      ,Guest_Card_Status
      ,Email
      ,Home_Phone
      ,IsDeleted
      ,Is_Primary_Applicant
      ,LastActivityDate
      ,LastModifiedDate
      ,LastModifiedById
      ,LastReferencedDate
      ,LastViewedDate
      ,Last_Yardi_Contact_Note
      ,Lead
      ,Name
      ,Other_Phone
      ,OwnerId
      ,Selected_Property_Address
      ,Selected_Property_Code
      ,SystemModstamp
      ,Yardi_Property
      ,Yardi_Prospect_Code
      ,CURRENT_TIMESTAMP::timestamp_ntz(9)          AS etl_inserted_date
      ,CURRENT_USER()                               AS etl_inserted_by
      ,TRUE                                         AS is_current
  FROM CTE
       QUALIFY ROW_NUMBER() OVER (PARTITION BY Prospect_Key ORDER BY ID DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_SALESFORCE_YARDI_PROSPECTS__INSERT;