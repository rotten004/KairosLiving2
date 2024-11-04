/*CHANGE*/ 

CREATE OR REPLACE VIEW STAGE.VW_SALESFORCE_CONTACT__INSERT AS
WITH CTE AS (
        SELECT NULLIF(t.$1::STRING,'')                           AS Id
        ,NULLIF(t.$2::STRING,'')                                 AS IsDeleted
        ,NULLIF(t.$3::STRING,'')                                 AS MasterRecordId
        ,NULLIF(t.$4::STRING,'')                                 AS AccountId
        ,NULLIF(t.$5::STRING,'')                                 AS LastName
        ,NULLIF(t.$6::STRING,'')                                 AS FirstName
        ,NULLIF(t.$7::STRING,'')                                 AS Salutation
        ,NULLIF(t.$8::STRING,'')                                 AS MiddleName
        ,NULLIF(t.$9::STRING,'')                                 AS Suffix
        ,NULLIF(t.$10::STRING,'')                                AS Name
        ,NULLIF(t.$11::STRING,'')                                AS MailingStreet
        ,NULLIF(t.$12::STRING,'')                                AS MailingCity
        ,NULLIF(t.$13::STRING,'')                                AS MailingState
        ,NULLIF(t.$14::STRING,'')                                AS MailingPostalCode
        ,NULLIF(t.$15::STRING,'')                                AS MailingCountry
        ,TRY_TO_NUMBER(NULLIF(t.$16::STRING,''),18,15)           AS MailingLatitude
        ,TRY_TO_NUMBER(NULLIF(t.$17::STRING,''),18,15)           AS MailingLongitude
        ,NULLIF(t.$18::STRING,'')                                AS MailingGeocodeAccuracy
        ,NULLIF(t.$19::STRING,'')                                AS Phone
        ,NULLIF(t.$20::STRING,'')                                AS Fax
        ,NULLIF(t.$21::STRING,'')                                AS MobilePhone
        ,NULLIF(t.$22::STRING,'')                                AS ReportsToId
        ,NULLIF(t.$23::STRING,'')                                AS Email
        ,NULLIF(t.$24::STRING,'')                                AS Title
        ,NULLIF(t.$25::STRING,'')                                AS Department
        ,NULLIF(t.$26::STRING,'')                                AS OwnerId
        ,NULLIF(t.$27::STRING,'')                                AS CreatedDate
        ,NULLIF(t.$28::STRING,'')                                AS CreatedById
        ,NULLIF(t.$29::STRING,'')                                AS LastModifiedDate
        ,NULLIF(t.$30::STRING,'')                                AS LastModifiedById
        ,NULLIF(t.$31::STRING,'')                                AS SystemModstamp
        ,NULLIF(t.$32::STRING,'')                                AS LastActivityDate
        ,NULLIF(t.$33::STRING,'')                                AS LastCURequestDate
        ,NULLIF(t.$34::STRING,'')                                AS LastCUUpdateDate
        ,NULLIF(t.$35::STRING,'')                                AS LastViewedDate
        ,NULLIF(t.$36::STRING,'')                                AS LastReferencedDate
        ,NULLIF(t.$37::STRING,'')                                AS EmailBouncedReason
        ,NULLIF(t.$38::STRING,'')                                AS EmailBouncedDate
        ,NULLIF(t.$39::STRING,'')                                AS IsEmailBounced
        ,NULLIF(t.$40::STRING,'')                                AS PhotoUrl
        ,NULLIF(t.$41::STRING,'')                                AS Jigsaw
        ,NULLIF(t.$42::STRING,'')                                AS JigsawContactId
        ,NULLIF(t.$43::STRING,'')                                AS IndividualId
        ,NULLIF(t.$44::STRING,'')                                AS Deal__c
        ,NULLIF(t.$45::STRING,'')                                AS Additional_Seller__c
        ,NULLIF(t.$46::STRING,'')                                AS Additional_Seller_2__c
        ,NULLIF(t.$47::STRING,'')                                AS Additional_Broker__c
        ,NULLIF(t.$48::STRING,'')                                AS Region__c
        ,NULLIF(t.$49::STRING,'')                                AS Contact_Type__c
        ,NULLIF(t.$50::STRING,'')                                AS Contact_Subtype__c
        ,NULLIF(t.$51::STRING,'')                                AS Primary_Contact_Phone__c
        ,NULLIF(t.$52::STRING,'')                                AS smagicinteract__SMSOptOut__c
        ,NULLIF(t.$53::STRING,'')                                AS Tags__c 
    FROM @STAGE.AZSTAGE/SALESFORCE/CONTACT/CONTACT.csv (file_format => 'STAGE.CSV_FORMAT') AS t
    WHERE Id IS NOT NULL AND Name IS NOT NULL
)


SELECT Id
    ,IsDeleted
    ,MasterRecordId
    ,AccountId
    ,LastName
    ,FirstName
    ,Salutation
    ,MiddleName
    ,Suffix
    ,Name
    ,MailingStreet
    ,MailingCity
    ,MailingState
    ,MailingPostalCode
    ,MailingCountry
    ,MailingLatitude
    ,MailingLongitude
    ,MailingGeocodeAccuracy
    ,Phone
    ,Fax
    ,MobilePhone
    ,ReportsToId
    ,Email
    ,Title
    ,Department
    ,OwnerId
    ,CreatedDate
    ,CreatedById
    ,LastModifiedDate
    ,LastModifiedById
    ,SystemModstamp
    ,LastActivityDate
    ,LastCURequestDate
    ,LastCUUpdateDate
    ,LastViewedDate
    ,LastReferencedDate
    ,EmailBouncedReason
    ,EmailBouncedDate
    ,IsEmailBounced
    ,PhotoUrl
    ,Jigsaw
    ,JigsawContactId
    ,IndividualId
    ,Deal__c
    ,Additional_Seller__c
    ,Additional_Seller_2__c
    ,Additional_Broker__c
    ,Region__c
    ,Contact_Type__c
    ,Contact_Subtype__c
    ,Primary_Contact_Phone__c
    ,smagicinteract__SMSOptOut__c
    ,Tags__c
    ,CURRENT_TIMESTAMP::timestamp_ntz(9)         AS etl_inserted_date
    ,CURRENT_USER()                              AS etl_inserted_by
    ,TRUE              AS is_current
    FROM CTE
QUALIFY ROW_NUMBER() OVER (PARTITION BY Name ORDER BY ID DESC) = 1
;

/*ROLLBACK*/
SELECT 1;