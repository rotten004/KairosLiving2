/*CHANGE*/
CREATE OR REPLACE VIEW DV_STAGE.VW_YARDI_MISMATCHED_ADDRESSES AS
-- Query looking for the Yardi Addresses that don't match a Salesforce Validated Address
with homes 
AS (
SELECT DISTINCT id AS Salesforce_ID
  ,Billing_Address_Status__c AS Validation_Status
  ,Name AS Salesforce_Record_Name
  ,UPPER(Mailing_Address_Label__c) as Validated_Address_Full
  ,UPPER(CONCAT(address__c,' ',city__c, ' ', state__c, ' ', left(zip1__c,5)))                                as Validated_Address_Full_Zip5
  ,ADDRESS__C AS Validated_Address
  ,city__c AS Validated_City
  ,state__c AS Validated_State
  ,left(zip1__c,5) AS Validated_Zip
  ,ADDRESS_VERIFICATION_TIME_STAMP__C AS  Validation_Timestamp
  ,Approved_For_Address_Pipeline__c
  ,Address_Change_Type__c
FROM 
  SALESFORCE.HOMES
WHERE
  Billing_Address_Status__c = 'Verified' 
  and IS_CURRENT = 'TRUE'
  and Approved_For_Address_Pipeline__c = 'TRUE'
  and Name = concat(Address__c,' ', City__c,' ', State__c,' ',left(Zip1__c,5))
  and home_closing_status__c in ('Closed','Under Contract','Closing Date Confirmed','Wrapped Up') 
  and opportunity_stage__c != 'Deal Lost'
)
, yardi AS (
SELECT p.yardi_id AS Yardi_ID
    ,p.legal_entity AS Legal_Entity
    ,p.hproperty AS Property_Hmy
    ,u.homeid as salesforce_home_id
    ,p.address as Current_Address
    ,p.city as Current_City
    ,p.state as Current_State
    ,p.zipcode as Current_Zip
    ,UPPER(CONCAT(address,' ',city, ' ', state, ' ', zipcode)) AS Current_Address_Full
FROM raw_yardi.kl_property p
INNER JOIN raw_yardi.propbut_underwriting u on u.hcode = p.hproperty
WHERE p.yardi_id like 'h%'
  and p.acquisition_date is not null and p.sale_date is null
)
select salesforce_id, yardi_id, validated_address_full_zip5, current_address_full, Validation_Timestamp,
    Approved_For_Address_Pipeline__c, Address_Change_Type__c
FROM homes
LEFT OUTER JOIN yardi on homes.Salesforce_ID = yardi.salesforce_home_id
where UPPER(homes.Validated_Address_Full_Zip5) != UPPER(yardi.current_address_full);


/*ROLLBACK*/

SELECT 1;