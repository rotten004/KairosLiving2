/*CHANGE*/ 

CREATE OR REPLACE VIEW STAGE.VW_SALESFORCE_ACCOUNT__INSERT AS
WITH CTE AS (
			SELECT NULLIF(t.$1::STRING,'')                           AS Id
			,NULLIF(t.$2::STRING,'')                                 AS IsDeleted
			,NULLIF(t.$3::STRING,'')                                 AS MasterRecordId
			,NULLIF(t.$4::STRING,'')                                 AS Name
			,NULLIF(t.$5::STRING,'')                                 AS Type
			,NULLIF(t.$6::STRING,'')                                 AS RecordTypeId
			,NULLIF(t.$7::STRING,'')                                 AS ParentId
			,NULLIF(t.$8::STRING,'')                                 AS BillingStreet
			,NULLIF(t.$9::STRING,'')                                 AS BillingCity
			,NULLIF(t.$10::STRING,'')                                AS BillingState
			,NULLIF(t.$11::STRING,'')                                AS BillingPostalCode
			,NULLIF(t.$12::STRING,'')                                AS BillingCountry
			,TRY_TO_NUMBER(NULLIF(t.$13::STRING,''),18,15)           AS BillingLatitude
			,TRY_TO_NUMBER(NULLIF(t.$14::STRING,''),18,15)           AS BillingLongitude
			,NULLIF(t.$15::STRING,'')                                AS BillingGeocodeAccuracy
			,NULLIF(t.$16::STRING,'')                                AS ShippingStreet
			,NULLIF(t.$17::STRING,'')                                AS ShippingCity
			,NULLIF(t.$18::STRING,'')                                AS ShippingState
			,NULLIF(t.$19::STRING,'')                                AS ShippingPostalCode
			,NULLIF(t.$20::STRING,'')                                AS ShippingCountry
			,TRY_TO_NUMBER(NULLIF(t.$21::STRING,''),18,15)           AS ShippingLatitude
			,TRY_TO_NUMBER(NULLIF(t.$22::STRING,''),18,15)           AS ShippingLongitude
			,NULLIF(t.$23::STRING,'')                                AS ShippingGeocodeAccuracy
			,NULLIF(t.$24::STRING,'')                                AS Phone
			,NULLIF(t.$25::STRING,'')                                AS Website
			,NULLIF(t.$26::STRING,'')                                AS PhotoUrl
			,NULLIF(t.$27::STRING,'')                                AS Industry
			,NULLIF(t.$28::STRING,'')                                AS NumberOfEmployees
			,NULLIF(t.$29::STRING,'')                                AS Description
			,NULLIF(t.$30::STRING,'')                                AS OwnerId
			,NULLIF(t.$31::STRING,'')                                AS CreatedDate
			,NULLIF(t.$32::STRING,'')                                AS CreatedById
			,NULLIF(t.$33::STRING,'')                                AS LastModifiedDate
			,NULLIF(t.$34::STRING,'')                                AS LastModifiedById
			,NULLIF(t.$35::STRING,'')                                AS SystemModstamp
			,NULLIF(t.$36::STRING,'')                                AS LastActivityDate
			,NULLIF(t.$37::STRING,'')                                AS LastViewedDate
			,NULLIF(t.$38::STRING,'')                                AS LastReferencedDate
			,NULLIF(t.$39::STRING,'')                                AS Jigsaw
			,NULLIF(t.$40::STRING,'')                                AS JigsawCompanyId
			,NULLIF(t.$41::STRING,'')                                AS AccountSource
			,NULLIF(t.$42::STRING,'')                                AS SicDesc
			,NULLIF(t.$43::STRING,'')                                AS Subtype__c
			,NULLIF(t.$44::STRING,'')                                AS Unique_ID__c
			,NULLIF(t.$45::STRING,'')                                AS Address__c
			,NULLIF(t.$46::STRING,'')                                AS City__c
			,NULLIF(t.$47::STRING,'')                                AS State__c
			,NULLIF(t.$48::STRING,'')                                AS Zip__c
			,NULLIF(t.$49::STRING,'')                                AS Primary_Email__c
			,NULLIF(t.$50::STRING,'')                                AS Primary_Phone__c
			,NULLIF(t.$51::STRING,'')                                AS Closing_Date__c
			,NULLIF(t.$52::STRING,'')                                AS Last_Inbound_Email__c
			,NULLIF(t.$53::STRING,'')                                AS Opportunity__c
            ,NULLIF(t.$54::STRING,'')                                AS RecordTypeName__c
    FROM @STAGE.AZSTAGE/SALESFORCE/ACCOUNT/ACCOUNT.csv (file_format => 'STAGE.CSV_FORMAT') AS t
    WHERE Id IS NOT NULL AND Name IS NOT NULL
)


SELECT Id
    ,IsDeleted
    ,MasterRecordId
    ,Name
    ,Type
    ,RecordTypeId
    ,ParentId
    ,BillingStreet
    ,BillingCity
    ,BillingState
    ,BillingPostalCode
    ,BillingCountry
    ,BillingLatitude
    ,BillingLongitude
    ,BillingGeocodeAccuracy
    ,ShippingStreet
    ,ShippingCity
    ,ShippingState
    ,ShippingPostalCode
    ,ShippingCountry
    ,ShippingLatitude
    ,ShippingLongitude
    ,ShippingGeocodeAccuracy
    ,Phone
    ,Website
    ,PhotoUrl
    ,Industry
    ,NumberOfEmployees
    ,Description
    ,OwnerId
    ,CreatedDate
    ,CreatedById
    ,LastModifiedDate
    ,LastModifiedById
    ,SystemModstamp
    ,LastActivityDate
    ,LastViewedDate
    ,LastReferencedDate
    ,Jigsaw
    ,JigsawCompanyId
    ,AccountSource
    ,SicDesc
    ,Subtype__c
    ,Unique_ID__c
    ,Address__c
    ,City__c
    ,State__c
    ,Zip__c
    ,Primary_Email__c
    ,Primary_Phone__c
    ,Closing_Date__c
    ,Last_Inbound_Email__c
    ,Opportunity__c
    ,RecordTypeName__c
    ,CURRENT_TIMESTAMP::timestamp_ntz(9)         AS etl_inserted_date
    ,CURRENT_USER()                              AS etl_inserted_by
    ,TRUE              AS is_current
    FROM CTE
QUALIFY ROW_NUMBER() OVER (PARTITION BY Name ORDER BY ID DESC) = 1
;

/*ROLLBACK*/
SELECT 1;