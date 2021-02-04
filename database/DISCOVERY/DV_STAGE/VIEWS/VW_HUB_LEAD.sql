/*CHANGE*/
CREATE OR REPLACE VIEW dv_stage.vw_hub_lead AS
SELECT SHA1(id)                                                     AS lead_key
      ,id                                                           AS salesforce_lead_id
      ,UTILITY.FN_CONVERT_ADDRESS_ID(company)                       AS formatted_address_id
      ,company                                                      AS formatted_address
      ,SHA1(UTILITY.FN_CONVERT_ADDRESS_ID(company))                 AS property_key
      ,status                                                       AS current_status
      ,type__c                                                      AS lead_type
      ,subtype__c                                                   AS lead_subtype
      ,lead_source__c                                               AS lead_source
      ,lastmodifieddate                                             AS last_modified_date
      ,CONVERT_TIMEZONE('UTC', CURRENT_TIMESTAMP)::TIMESTAMP_NTZ(9) AS etl_inserted_date
      ,CURRENT_USER()                                               AS etl_inserted_by 
  FROM salesforce.lead
 WHERE is_current = true
 QUALIFY ROW_NUMBER() OVER (PARTITION BY salesforce_lead_id ORDER BY etl_inserted_date DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS dv_stage.vw_hub_lead;