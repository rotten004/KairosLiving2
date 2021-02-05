/*CHANGE*/
CREATE OR REPLACE VIEW DV_STAGE.VW_SAT_PROPERTY_HC_LTV 
AS
SELECT NVL(C.FORMATTED_ADDRESS_ID, L.ADDRESS_FULL)  AS FORMATTED_ADDRESS_ID
        ,NVL(C.FORMATTED_ADDRESS, 'UNKNOWN')        AS FORMATTED_ADDRESS 
        ,NVL(C.ORIGINAL_ADDRESS_ID, 'UNKNOWN')      AS ORIGINAL_ADDRESS_ID 
        ,l.as_of_month
        ,l.fsd
        ,l.in_default
        ,l.last_default_date
        ,l.ltv_lwr
        ,l.ltv_mean
        ,l.ltv_upr
        ,l.property_value_lwr
        ,l.property_value_mean
        ,l.property_value_upr
        ,l.total_equity_lwr
        ,l.total_equity_mean
        ,l.total_equity_upr
        ,l.total_lien
        ,l.total_monthly_payments
        ,l.total_notice_ids
        ,L.CURRENT_LIENS_INFO 
        ,CURRENT_TIMESTAMP                          AS ETL_INSERTED_DATE
        ,CURRENT_USER()                             AS ETL_INSERTED_BY 
        ,L.IS_CURRENT
FROM HOUSECANARY.LTV_DETAILS    AS L
LEFT JOIN GOOGLE.CLEAN_ADDRESS  AS C ON C.FORMATTED_ADDRESS_ID = L.ADDRESS_FULL AND C.IS_PROCESSED = TRUE 
WHERE L.IS_CURRENT = TRUE 
;

/*ROLLBACK*/
CREATE OR REPLACE VIEW dv_stage.vw_sat_property_hc_ltv 
AS
SELECT COALESCE(c.formatted_address, l.address_full, 'UNKNOWN') AS address
        ,c.original_address
        ,UPPER(REPLACE(TRIM(REPLACE(COALESCE(c.formatted_address, address, 'UNKNOWN'), ',', '')), ' ', '-')) AS formatted_address
        ,l.as_of_month
        ,l.fsd
        ,l.in_default
        ,l.last_default_date
        ,l.ltv_lwr
        ,l.ltv_mean
        ,l.ltv_upr
        ,l.property_value_lwr
        ,l.property_value_mean
        ,l.property_value_upr
        ,l.total_equity_lwr
        ,l.total_equity_mean
        ,l.total_equity_upr
        ,l.total_lien
        ,l.total_monthly_payments
        ,l.total_notice_ids
        ,l.current_liens_arm_change_date
        ,l.current_liens_arm_index
        ,l.current_liens_due_date
        ,l.current_liens_grantee_1
        ,l.current_liens_grantee_1_forenames
        ,l.current_liens_grantee_2
        ,l.current_liens_grantee_2_forenames
        ,l.current_liens_grantor_1
        ,l.current_liens_grantor_2
        ,l.current_liens_heloc
        ,l.current_liens_interest_rate
        ,l.current_liens_is_arm
        ,l.current_liens_lender_type
        ,l.current_liens_lien_amount
        ,l.current_liens_lien_length_months
        ,l.current_liens_lien_months_completed_as_of_date
        ,l.current_liens_lien_type
        ,l.current_liens_monthly_payment
        ,l.current_liens_notice_ids
        ,l.current_liens_outstanding_principal
        ,l.current_liens_principal_paid_as_of_date
        ,l.current_liens_record_date
        ,l.current_liens_stand_alone_refi
        ,CURRENT_TIMESTAMP                      AS etl_inserted_date
        ,CURRENT_USER()                         AS etl_inserted_by
        ,TRUE                                   AS is_current
FROM  housecanary.ltv_details   AS l 
LEFT JOIN google.clean_address  AS c ON UPPER(REPLACE(REPLACE(c.formatted_address, ',', ''), ' ', '-')) = UPPER(REPLACE(l.address_full, ' ', '-')) AND c.is_processed = TRUE 
WHERE l.is_current = TRUE 
QUALIFY ROW_NUMBER() OVER(PARTITION BY address_full ORDER BY total_lien) = 1
;