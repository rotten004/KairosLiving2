/*CHANGE*/

INSERT OVERWRITE INTO SALESFORCE.LEAD_LEASING
WITH insert_key_and_date AS (
    SELECT SHA1(CONCAT_WS('|',Primary_Contact_Phone__c)) AS table_key_no_date
        ,max(etl_inserted_date) AS max_etl_inserted_date
    FROM salesforce.lead_bkp
    WHERE recordtypeid IN ('0123h000000VIukAAG','0123h000000VJ2PAAW','0123h000000VJK0AAO','0122h0000007WUWAA2','0122h0000007emFAAQ','0122h0000007jc4AAA')
    GROUP BY 1    
)
, my_values AS (
    SELECT lb.*, ikd.table_key_no_date
    FROM salesforce.lead_bkp lb
    LEFT JOIN insert_key_and_date ikd ON ikd.table_key_no_date = SHA1(CONCAT_WS('|',Primary_Contact_Phone__c))
                                        AND ikd.max_etl_inserted_date = lb.etl_inserted_date
    WHERE recordtypeid IN ('0123h000000VIukAAG','0123h000000VJ2PAAW','0123h000000VJK0AAO','0122h0000007WUWAA2','0122h0000007emFAAQ','0122h0000007jc4AAA')
        AND Primary_Contact_Phone__c is not null
)
SELECT SHA1(CONCAT_WS('|',Primary_Contact_Phone__c, ETL_INSERTED_DATE)) AS TABLE_KEY
    ,ID
    ,Name
    ,Company
    ,OwnerId
    ,RecordTypeId
    ,NULL AS CreatedDate
    ,CreatedById
    ,Status
    ,City
    ,Email
    ,NULL AS LastActivityDate
    ,NULL AS LastModifiedDate
    ,LastModifiedById
    ,Address__c
    ,Baths__c
    ,Beds__c
    ,NULL AS Days_on_Market__c
    ,NULL AS Latitude__c
    ,NULL AS Longitude__c
    ,Lead_Date__c
    ,Lead_Source__c
    ,NULL AS LeadManual__c
    ,NULL AS Market_MSA__c
    ,NULL AS Matching_Rule__c
    ,Move_in_Date__c
    ,Primary_Contact_Phone__c
    ,Primary_Contact_Email__c
    ,Priority__c
    ,PostalCode
    ,Property_of_Interest__c
    ,NULL AS Recent_Activity__c
    ,Snowflake_Contact_Key__c
    ,Street
    ,State
    ,Type__c
    ,Unique_Id__c
    ,Yardi_Master_Status__c
    ,Yardi_Property__c
    ,Yardi_Property_Code__c
    ,Yardi_Property_Status__c

	,ETL_INSERTED_DATE
	,ETL_INSERTED_BY
	,CASE WHEN table_key_no_date is not null THEN TRUE
        ELSE FALSE end as IS_CURRENT
	,ETL_TASK_KEY
	,HASH_DIFF_KEY
FROM my_values;

/*ROLLBACK*/
SELECT 1;
