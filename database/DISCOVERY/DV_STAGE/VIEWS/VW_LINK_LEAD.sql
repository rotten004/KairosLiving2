/*CHANGE*/ 
CREATE OR REPLACE VIEW dv_stage.vw_link_lead AS 
/* Note that we don't pull the address validator records into this, they only exist in the property tables */
WITH dtls AS (
    SELECT -- HOUSE CANARY
           c.formatted_address_id,
           UPPER(NVL(listing_office_name, 'UNKNOWN'))                     AS listing_office_name, 
           UPPER(NVL(NULLIF(TRIM(listing_agent_name), ''), 'UNKNOWN'))    AS contact_name, 
           UPPER(NVL(listing_agent_phone, 'UNKNOWN'))                     AS contact_phone, 
           UPPER(NVL(listing_agent_email, 'UNKNOWN'))                     AS contact_email,
           l.is_current,
           l.etl_inserted_date,
           l.etl_inserted_by
      FROM housecanary.lead_feed AS l
      JOIN google.clean_address AS c   ON c.original_address_id = l.id

     UNION ALL

    SELECT -- DEAL UPLOAD
           c.formatted_address_id,
           UPPER(NVL(agent_company, 'UNKNOWN'))                     AS listing_office_name, 
           UPPER(NVL(NULLIF(TRIM(agent_name), ''), 'UNKNOWN'))      AS contact_name, 
           UPPER(NVL(agent_phone, 'UNKNOWN'))                       AS contact_phone, 
           UPPER(NVL(agent_email, 'UNKNOWN'))                       AS contact_email,
           l.is_current,
           l.etl_inserted_date,
           l.etl_inserted_by
      FROM one_off.deal_upload AS l
      JOIN google.clean_address AS c   ON c.original_address_id = l.address_full_id

     UNION ALL

     SELECT -- SWIFT
           c.formatted_address_id,
           'UNKNOWN'                                                AS listing_office_name, 
           UPPER(NVL(NULLIF(TRIM(agent_name), ''), 'UNKNOWN'))      AS contact_name, 
           UPPER(NVL(agent_phone, 'UNKNOWN'))                       AS contact_phone, 
           UPPER(NVL(agent_email, 'UNKNOWN'))                       AS contact_email,
           l.is_current,
           l.etl_inserted_date,
           l.etl_inserted_by
      FROM one_off.vw_swift AS l
      JOIN google.clean_address AS c   ON c.original_address_id = l.address_full_id
), sf AS (
    SELECT unique_id__c,
           id,
           utility.fn_convert_address_id(company) as formatted_address_id,
           status,
           etl_inserted_date
      FROM salesforce.lead
     WHERE is_current = true
    QUALIFY ROW_NUMBER() OVER (PARTITION BY id ORDER BY etl_inserted_date DESC) = 1
)
SELECT DISTINCT 
       SHA1(l.formatted_address_id)   AS property_key,
       SHA1(TRIM(CONCAT_WS(' ',l.listing_office_name, l.contact_name, l.contact_phone, l.contact_email)::STRING)) AS contact_key,
       l.formatted_address_id,
       l.listing_office_name,
       l.contact_name,
       l.contact_phone,
       l.contact_email,
       sf.id,
       sf.status,
       l.is_current,
       l.etl_inserted_date,
       l.etl_inserted_by
  FROM dtls l
  LEFT JOIN sf 
       ON sf.unique_id__c = SHA1(l.formatted_address_id)
 WHERE l.is_current = true
QUALIFY ROW_NUMBER() OVER(PARTITION BY property_key, contact_key ORDER BY l.etl_inserted_date DESC) = 1
;

/*ROLLBACK*/
DROP TABLE IF EXISTS dv_stage.vw_link_lead;