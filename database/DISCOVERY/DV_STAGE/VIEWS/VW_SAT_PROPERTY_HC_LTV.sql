-- INSERT INTO datahub_prod.stage.sat_property_hc_ltv 
CREATE OR REPLACE VIEW dv_stage.vw_sat_property_hc_ltv AS
SELECT    Nvl(COALESCE(c.formatted_address, l.address_full), 'UNKNOWN')                                            AS address,
          c.original_address                                                                                       AS original_address,
          Upper(Replace(Trim(Replace(Nvl(COALESCE(c.formatted_address, address), 'UNKNOWN'), ',', '')), ' ', '-')) AS formatted_address, 
          l.as_of_month                                                                                            AS as_of_month,
          l.fsd                                                                                                    AS fsd,
          l.in_default                                                                                             AS in_default,
          l.last_default_date                                                                                      AS last_default_date,
          l.ltv_lwr                                                                                                AS ltv_lwr,
          l.ltv_mean                                                                                               AS ltv_mean,
          l.ltv_upr                                                                                                AS ltv_upr,
          l.property_value_lwr                                                                                     AS property_value_lwr,
          l.property_value_mean                                                                                    AS property_value_mean,
          l.property_value_upr                                                                                     AS property_value_upr,
          l.total_equity_lwr                                                                                       AS total_equity_lwr,
          l.total_equity_mean                                                                                      AS total_equity_mean,
          l.total_equity_upr                                                                                       AS total_equity_upr,
          l.total_lien                                                                                             AS total_lien,
          l.total_monthly_payments                                                                                 AS total_monthly_payments,
          l.total_notice_ids                                                                                       AS total_notice_ids,
          l.current_liens_arm_change_date                                                                          AS current_liens_arm_change_date,
          l.current_liens_arm_index                                                                                AS current_liens_arm_index,
          l.current_liens_due_date                                                                                 AS current_liens_due_date,
          l.current_liens_grantee_1                                                                                AS current_liens_grantee_1,
          l.current_liens_grantee_1_forenames                                                                      AS current_liens_grantee_1_forenames,
          l.current_liens_grantee_2                                                                                AS current_liens_grantee_2,
          l.current_liens_grantee_2_forenames                                                                      AS current_liens_grantee_2_forenames,
          l.current_liens_grantor_1                                                                                AS current_liens_grantor_1,
          l.current_liens_grantor_2                                                                                AS current_liens_grantor_2,
          l.current_liens_heloc                                                                                    AS current_liens_heloc,
          l.current_liens_interest_rate                                                                            AS current_liens_interest_rate,
          l.current_liens_is_arm                                                                                   AS current_liens_is_arm,
          l.current_liens_lender_type                                                                              AS current_liens_lender_type,
          l.current_liens_lien_amount                                                                              AS current_liens_lien_amount,
          l.current_liens_lien_length_months                                                                       AS current_liens_length_months,
          l.current_liens_lien_months_completed_as_of_date                                                         AS current_liens_lien_months_completed,
          l.current_liens_lien_type                                                                                AS current_liens_lien_type,
          l.current_liens_monthly_payment                                                                          AS current_liens_monthly_payment,
          l.current_liens_notice_ids                                                                               AS current_liens_notice_ids,
          l.current_liens_outstanding_principal                                                                    AS current_liens_outstanding_principal,
          l.current_liens_principal_paid_as_of_date                                                                AS current_liens_principal_paid,
          l.current_liens_record_date                                                                              AS current_liens_record_date,
          l.current_liens_stand_alone_refi                                                                         AS current_liens_stand_alone_refi,
        --   @TaskKey                                                                                                 AS etl_task_key,
          CURRENT_TIMESTAMP :: timestamp_ntz(9)                                                                    AS etl_inserted_date,
          CURRENT_USER()                                                                                           AS etl_inserted_by,
          1                                                                                                        AS is_current
FROM      housecanary.ltv_details l 
LEFT JOIN google.clean_address c 
ON        upper(replace(replace(c.formatted_address, ',', ''), ' ', '-')) = upper( replace(l.address_full, ' ', '-')) 
WHERE     1=1
-- AND l.etl_inserted_date >= '@CDCMinDate' 
AND       l.is_current = true 
AND       c.is_processed = true qualify row_number() OVER( partition BY address_full ORDER BY total_lien) = 1
;