/*CHANGE*/
CREATE OR REPLACE VIEW dv_stage.vw_sat_contact AS  
WITH dtls AS (
    SELECT 
             UPPER(NVL(agent_company, 'UNKNOWN'))                       AS listing_office_name
            ,UPPER(NVL(NULLIF(TRIM(agent_name), ''), 'UNKNOWN'))        AS contact_name
            ,UPPER(NVL(agent_phone, 'UNKNOWN'))                         AS contact_phone
            ,UPPER(NVL(agent_email, 'UNKNOWN'))                         AS contact_email
            ,'DEAL UPLOAD'                                              AS source_name
            ,etl_inserted_date                                          AS etl_inserted_date
            ,CURRENT_USER()                                             AS etl_inserted_by
            ,true                                                       AS is_current 
      FROM raw_one_off.deal_upload 
     WHERE is_current = true

    UNION ALL

    SELECT 
             UPPER(NVL(listing_office_name, 'UNKNOWN'))                     AS listing_office_name 
            ,UPPER(NVL(NULLIF(TRIM(listing_agent_name), ''), 'UNKNOWN'))    AS contact_name 
            ,UPPER(NVL(listing_agent_phone, 'UNKNOWN'))                     AS contactt_phone 
            ,UPPER(NVL(listing_agent_email, 'UNKNOWN'))                     AS contact_email
            ,'HOUSE CANARY'                                                 AS source_name
            ,l.etl_inserted_date                                            AS etl_inserted_date
            ,CURRENT_USER()                                                 AS etl_inserted_by
            ,true                                                           AS is_current 
      FROM housecanary.lead_feed l
      JOIN google.clean_address c ON c.original_address_id = l.id
     WHERE is_current = true

    UNION ALL

    SELECT  DISTINCT
            'UNKNOWN'                                               AS listing_office_name
            ,UPPER(NVL(NULLIF(TRIM(seller_name_1),''),'UNKNOWN'))   AS contact_name
            ,UPPER(NVL(NULLIF(TRIM(seller_phone_1),''),'UNKNOWN'))  AS contact_phone
            ,UPPER(NVL(NULLIF(TRIM(seller_email_1),''),'UNKNOWN'))  AS contact_email
            ,'SWIFT'                                                AS source_name
            ,etl_inserted_date                                      AS etl_inserted_date
            ,CURRENT_USER()                                         AS etl_inserted_by
            ,true                                                   AS is_current 
    FROM dv_stage.vw_src_swift 
    WHERE is_current = true 

    UNION ALL
    SELECT 'UNKNOWN','UNKNOWN','UNKNOWN','UNKNOWN','DEAL UPLOAD','1900-01-01','UNKNOWN', true
    UNION ALL
    SELECT 'UNKNOWN','UNKNOWN','UNKNOWN','UNKNOWN','HOUSE CANARY','1900-01-01','UNKNOWN', true
    UNION ALL
    SELECT 'UNKNOWN','UNKNOWN','UNKNOWN','UNKNOWN','SWIFT','1900-01-01','UNKNOWN', true
)
SELECT DISTINCT listing_office_name,
       contact_name,
       REPLACE(contact_phone,'.','-') AS contact_phone,
       contact_email,
       source_name,
       etl_inserted_date,
       etl_inserted_by,
       is_current
  FROM dtls
 QUALIFY ROW_NUMBER() OVER (PARTITION BY listing_office_name, contact_name, contact_phone, contact_email, source_name ORDER BY etl_inserted_date DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS dv_stage.vw_sat_contact;