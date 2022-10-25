/*CHANGE*/ 
CREATE OR REPLACE VIEW STAGE.VW_SALESFORCE_YARDI_PROPERTY__INSERT AS
WITH CTE AS (
    SELECT NULLIF(t.$1::STRING,'')                          AS Id
          ,TRY_TO_TIMESTAMP(NULLIF(t.$2::STRING,''))        AS Acquisition_Date
          ,TRY_TO_NUMBER(NULLIF(t.$3::STRING,''),18,0)      AS Active_Leads
          ,TRY_TO_NUMBER(NULLIF(t.$4::STRING,''),18,0)      AS Active_Yardi_Guest_Cards
          ,NULLIF(t.$5::STRING,'')                          AS Address
          ,TRY_TO_NUMBER(NULLIF(t.$6::STRING,''),4,1)       AS Bathrooms
          ,TRY_TO_NUMBER(NULLIF(t.$7::STRING,''),4,0)       AS Bedrooms
          ,NULLIF(t.$8::STRING,'')                          AS City
          ,NULLIF(t.$9::STRING,'')                          AS CreatedById
          ,TRY_TO_TIMESTAMP(NULLIF(t.$10::STRING,''))       AS CreatedDate
          ,NULLIF(t.$11::STRING,'')                         AS Homes
          ,TRY_TO_BOOLEAN(NULLIF(t.$12::STRING,''))         AS IsDeleted
          ,TRY_TO_TIMESTAMP(NULLIF(t.$13::STRING,''))       AS LastActivityDate
          ,TRY_TO_TIMESTAMP(NULLIF(t.$14::STRING,''))       AS LastModifiedDate
          ,NULLIF(t.$15::STRING,'')                         AS LastModifiedById
          ,TRY_TO_TIMESTAMP(NULLIF(t.$16::STRING,''))       AS LastReferencedDate
          ,TRY_TO_TIMESTAMP(NULLIF(t.$17::STRING,''))       AS LastViewedDate
          ,NULLIF(t.$18::STRING,'')                         AS Market_MSA
          ,NULLIF(t.$19::STRING,'')                         AS Name
          ,NULLIF(t.$20::STRING,'')                         AS OwnerId
          ,TRY_TO_NUMBER(NULLIF(t.$21::STRING,''),38,0)     AS Square_feet
          ,NULLIF(t.$22::STRING,'')                         AS State
          ,TRY_TO_TIMESTAMP(NULLIF(t.$23::STRING,''))       AS SystemModstamp
          ,NULLIF(t.$24::STRING,'')                         AS Type
          ,NULLIF(t.$25::STRING,'')                         AS Yardi_Master_Status
          ,NULLIF(t.$26::STRING,'')                         AS Yardi_Property_Code
          ,NULLIF(t.$27::STRING,'')                         AS Yardi_Property_Status
          ,NULLIF(t.$28::STRING,'')                         AS Zip  
      FROM @STAGE.AZSTAGE/SALESFORCE/YARDI_PROPERTY/YARDI_PROPERTY.csv (file_format => 'STAGE.CSV_FORMAT') AS t
     WHERE Id IS NOT NULL AND Address IS NOT NULL AND City IS NOT NULL AND State IS NOT NULL AND Zip IS NOT NULL
)
SELECT Id
      ,UTILITY.FN_BUILD_ADDRESS_ID(Address, NULL, City, State, Zip)     AS Property_Key 
      ,Acquisition_Date
      ,Active_Leads
      ,Active_Yardi_Guest_Cards 
      ,Address
      ,Bathrooms
      ,Bedrooms
      ,City
      ,CreatedById
      ,CreatedDate
      ,Homes
      ,IsDeleted
      ,LastActivityDate
      ,LastModifiedDate
      ,LastModifiedById
      ,LastReferencedDate
      ,LastViewedDate
      ,Market_MSA
      ,Name
      ,OwnerId
      ,Square_feet
      ,State
      ,SystemModstamp
      ,Type
      ,Yardi_Master_Status
      ,Yardi_Property_Code
      ,Yardi_Property_Status
      ,Zip 
      ,CURRENT_TIMESTAMP::timestamp_ntz(9)          AS etl_inserted_date
      ,CURRENT_USER()                               AS etl_inserted_by
      ,TRUE                                         AS is_current
  FROM CTE
       QUALIFY ROW_NUMBER() OVER (PARTITION BY Property_Key ORDER BY ID DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS STAGE.VW_SALESFORCE_YARDI_PROPERTY__INSERT;