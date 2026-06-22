/*CHANGE*/
CREATE OR REPLACE VIEW DV_STAGE.VW_LINK_CONTACT_APPLICANT AS
WITH opp AS (
    SELECT DISTINCT
        id
        ,Findigs_Group_id__c
    FROM SALESFORCE.OPPORTUNITY_APPLICANT
    WHERE IS_CURRENT = TRUE
)
, prior_kp AS (
    SELECT a.FINDIGS_APPLICANT_ID
          ,LISTAGG(DISTINCT kp.PROSPECT_STATUS, ', ') WITHIN GROUP (ORDER BY kp.PROSPECT_STATUS) AS statuses
      FROM RAW_FINDIGS_ETL.Applications a
      JOIN RAW_YARDI.KL_PROSPECT kp
        ON (   UPPER(kp.email) = UPPER(a.APPLICANT_EMAIL)
            OR kp.office = a.APPLICANT_PHONE_NUMBER
            OR kp.home   = a.APPLICANT_PHONE_NUMBER
            OR kp.fax    = a.APPLICANT_PHONE_NUMBER
            OR kp.cell   = a.APPLICANT_PHONE_NUMBER)
       AND (a.PMS_APPLICANT_ID IS NULL OR kp.prospect_id != a.PMS_APPLICANT_ID)
     GROUP BY a.FINDIGS_APPLICANT_ID
)
, prior_kt AS (
    SELECT a.FINDIGS_APPLICANT_ID
          ,LISTAGG(DISTINCT kt.resident_status, ', ') WITHIN GROUP (ORDER BY kt.resident_status) AS statuses
      FROM RAW_FINDIGS_ETL.Applications a
      JOIN RAW_YARDI.KL_TENANT kt
        ON (   UPPER(kt.email)   = UPPER(a.APPLICANT_EMAIL)
            OR UPPER(kt.email_2) = UPPER(a.APPLICANT_EMAIL)
            OR kt.office = a.APPLICANT_PHONE_NUMBER
            OR kt.home   = a.APPLICANT_PHONE_NUMBER
            OR kt.fax    = a.APPLICANT_PHONE_NUMBER
            OR kt.cell   = a.APPLICANT_PHONE_NUMBER)
     GROUP BY a.FINDIGS_APPLICANT_ID
)
SELECT
    ----------------------------------------
    -- APPLICANT CREDIT & ID (ca)
    ----------------------------------------
    ca.APPLICANT_ASSETS_LIQUID_TOTAL                        AS applicant_assets_liquid_total
    ,ca.APPLICANT_CREDIT_NUM_CRA_WARNINGS                   AS applicant_credit_num_cra_warnings
    ,ca.APPLICANT_CREDIT_REPORT_PROVIDER                    AS applicant_credit_report_provider
    ,ca.APPLICANT_CREDIT_SCORE                              AS applicant_credit_score
    ,ca.APPLICANT_ID_CONFIDENCE_SCORE                       AS applicant_id_confidence_score
    ,ca.APPLICANT_ID_ISSUING_STATE                          AS applicant_id_issuing_state
    
    ----------------------------------------
    -- APPLICANT CURRENT HOUSING (ca)
    ----------------------------------------
    ,ca.APPLICANT_CURRENT_HOUSING_ADDRESS_LINE_1            AS applicant_current_housing_address_line_1
    ,ca.APPLICANT_CURRENT_HOUSING_CITY                      AS applicant_current_housing_city
    ,ca.APPLICANT_CURRENT_HOUSING_STATE                     AS applicant_current_housing_state
    ,ca.APPLICANT_CURRENT_HOUSING_ZIP                       AS applicant_current_housing_zip
    ,ca.APPLICANT_CURRENT_HOUSING_STARTED_AT                AS applicant_current_housing_started_at
    ,ca.APPLICANT_CURRENT_HOUSING_TYPE                      AS applicant_current_housing_type
    ,ca.APPLICANT_CURRENT_HOUSING_PAYMENT_TYPE              AS applicant_current_housing_payment_type
    ,ca.APPLICANT_CURRENT_HOUSING_PAYMENT_RESPONSIBILITY    AS applicant_current_housing_payment_respon
    ,ca.APPLICANT_CURRENT_HOUSING_PAYMENT_AMOUNT            AS applicant_current_housing_payment_amount
    ,ca.APPLICANT_CURRENT_HOUSING_TOTAL_PAYMENT_AMOUNT      AS applicant_current_housing_total_payment
    ,ca.APPLICANT_CURRENT_HOUSING_PAYMENT_SHARE_PCT         AS applicant_current_housing_payment_share
    
    ----------------------------------------
    -- APPLICANT DESIRED MOVE-IN (ca)
    ----------------------------------------
    ,ca.APPLICANT_DESIRED_MOVE_IN_DATE                      AS applicant_desired_move_in_date

    ----------------------------------------
    -- APPLICANT CONTACT INFORMATION (ca)
    ----------------------------------------
    
    ,ca.APPLICANT_FULL_NAME                                 AS applicant_full_name
    ,ca.APPLICANT_FIRST_NAME                                AS applicant_first_name
    ,ca.APPLICANT_LAST_NAME                                 AS applicant_last_name
    ,ca.APPLICANT_EMAIL                                     AS applicant_email
    ,ca.APPLICANT_PHONE_NUMBER                              AS applicant_phone_number
    ----------------------------------------
    -- APPLICANT EMPLOYMENT (ca)
    ----------------------------------------
    ,ca.APPLICANT_EMPLOYMENT_EMPLOYER_NAME                  AS applicant_employment_employer_name
    ,ca.APPLICANT_EMPLOYMENT_JOB_TITLE                      AS applicant_employment_job_title
    ,ca.APPLICANT_EMPLOYMENT_PAYMENT_FREQUENCY              AS applicant_employment_payment_frequency
    ,ca.APPLICANT_EMPLOYMENT_START_DATE                     AS applicant_employment_start_date
    ,ca.APPLICANT_EMPLOYMENT_STATUS                         AS applicant_employment_status
    
    ----------------------------------------
    -- APPLICANT HOUSEHOLD (ca)
    ----------------------------------------
    ,ca.APPLICANT_HOUSEHOLD_NUM_DEPENDENTS                  AS applicant_household_num_dependents
    ,ca.APPLICANT_HOUSEHOLD_NUM_PETS                        AS applicant_household_num_pets
    ,ca.APPLICANT_HOUSEHOLD_NUM_VEHICLES                    AS applicant_household_num_vehicles
    
    ----------------------------------------
    -- APPLICANT INCOME (ca)
    ----------------------------------------
    ,ca.APPLICANT_INCOME_CANONICAL                          AS applicant_income_canonical
    ,ca.APPLICANT_INCOME_NUM_SOURCES                        AS applicant_income_num_sources
    ,ca.APPLICANT_INCOME_PM_DECISION                        AS applicant_income_pm_decision
    ,ca.APPLICANT_INCOME_SELF_REPORTED                      AS applicant_income_self_reported
    ,ca.APPLICANT_INCOME_VERIFIED                           AS applicant_income_verified
    
    ----------------------------------------
    -- APPLICANT STATUS & TYPE (ca)
    ----------------------------------------
    ,ca.APPLICANT_STATUS                                    AS applicant_status
    ,ca.APPLICANT_TYPE                                      AS applicant_type
    
    ----------------------------------------
    -- APPLICATION DATES & STATUS (ca)
    ----------------------------------------
    ,CONVERT_TIMEZONE('UTC', 'America/Chicago', ca.APPLICATION_COMPLETED_AT::TIMESTAMP_NTZ)   AS application_completed_at
    ,CONVERT_TIMEZONE('UTC', 'America/Chicago', ca.APPLICATION_CREATED_AT::TIMESTAMP_NTZ)    AS application_created_at
    ,CONVERT_TIMEZONE('UTC', 'America/Chicago', ca.APPLICATION_LAST_UPDATED_AT::TIMESTAMP_NTZ) AS application_last_updated_at
    ,CONVERT_TIMEZONE('UTC', 'America/Chicago', ca.APPLICATION_LAST_CHAT_AT::TIMESTAMP_NTZ)  AS application_last_chat_at
    
    ----------------------------------------
    -- APPLICATION FEES (ca)
    ----------------------------------------
    ,ca.APPLICATION_FEE                                     AS application_fee
    ,ca.APPLICATION_FEE_AMOUNT_REFUNDED                     AS application_fee_amount_refunded
    ,ca.APPLICATION_FEE_IS_WAIVED                           AS application_fee_is_waived
    ,CONVERT_TIMEZONE('UTC', 'America/Chicago', ca.APPLICATION_FEE_TRANSACTION_AT::TIMESTAMP_NTZ) AS application_fee_transaction_at
    ,ca.APPLICATION_FEE_IS_ANY_REFUNDED                     AS application_fee_is_any_refunded
    ,ca.APPLICATION_FEE_PM_REVENUE                          AS application_fee_pm_revenue
    
    ----------------------------------------
    -- APPLICATION CONNECTIVITY & DOCS (ca)
    ----------------------------------------
    ,ca.APPLICATION_HAS_CONNECTED_BANK                      AS application_has_connected_bank
    ,ca.APPLICATION_HAS_CONNECTED_PAYROLL                   AS application_has_connected_payroll
    ,ca.APPLICATION_HAS_LINKED_ACCOUNTS                     AS application_has_linked_accounts
    ,ca.APPLICATION_HAS_UPLOADED_DOCS                       AS application_has_uploaded_docs
    
    ----------------------------------------
    -- APPLICATION INCOME & REVIEW (ca)
    ----------------------------------------
    ,ca.APPLICATION_INCOME_METHOD                           AS application_income_method
    ,ca.APPLICATION_IS_MANUAL_REVIEW                        AS application_is_manual_review
    
    ----------------------------------------
    -- APPLICATION TOPIC COMPLETION (ca)
    ----------------------------------------
    ,ca.APPLICATION_IS_TOPIC_COMPLETE_FINANCIAL_STABILITY   AS application_is_topic_complete_financial
    ,ca.APPLICATION_IS_TOPIC_COMPLETE_HOUSING_HISTORY       AS application_is_topic_complete_housing_hi
    ,ca.APPLICATION_IS_TOPIC_COMPLETE_IDV                   AS application_is_topic_complete_idv
    ,ca.APPLICATION_IS_TOPIC_COMPLETE_PET_VERIFICATION      AS application_is_topic_complete_pet_verifi
    ,ca.APPLICATION_IS_TOPIC_COMPLETE_YOUR_HOUSEHOLD        AS application_is_topic_complete_your_house
    ,ca.APPLICATION_TOPICS_PROGRESS                         AS application_topics_progress
    
    ----------------------------------------
    -- APPLICATION RECOMMENDATIONS (ca)
    ----------------------------------------
    ,ca.APPLICATION_RECOMMENDATION_DUE_TO_CRIMINAL          AS application_recommendation_due_to_crimin
    ,ca.APPLICATION_RECOMMENDATION_DUE_TO_EVICTION          AS application_recommendation_due_to_evicti
    
    ----------------------------------------
    -- PMS INTEGRATION (ca)
    ----------------------------------------
    ,ca.PMS_APPLICANT_ID                                    AS pms_applicant_id
    ,ca.PMS_APPLICATION_URL                                 AS pms_application_url
    ,ca.FINDIGS_GROUP_ID                                    AS findigs_group_id
    ,ca.FINDIGS_APPLICANT_ID                                AS findigs_applicant_id     

    ----------------------------------------
    -- YARDI FIELDS (kp)
    ----------------------------------------
    ,kp.prospect_id                                         AS Yardi_Prospect_Code
    ,kp.hprospect                                           AS Yardi_Prospect_Hmy
    ,kp.PROSPECT_STATUS                                     AS Guest_Card_Status
    ,IFF(kp.hParent = 0,TRUE,FALSE)::BOOLEAN                AS Is_Primary_Applicant 

       ----------------------------------------
    -- YARDI FIELDS FOR APPLICATION FORM (prospect)
    ----------------------------------------
    ,p.sfedid                                               AS SSN
    ,p.dtdob                                                AS Date_of_Birth
    ,p.sempcompany                                          AS Employer_Name
    ,p.sempposition                                         AS Job_Title
    ,p.sempphone                                            AS Employer_Phone
    ,p.dincome                                              AS Salary_Amount
    
    ,p.semergname                                           AS Emergency_Contact_Name
    ,p.semergphone                                          AS Emergency_Contact_Phone

    ,ca.UNIT_STATE                                          AS unit_state   

    -- TRUE if this person has a Yardi record beyond the one matched via PMS_APPLICANT_ID
    ,(prior_kp.FINDIGS_APPLICANT_ID IS NOT NULL OR prior_kt.FINDIGS_APPLICANT_ID IS NOT NULL) AS Previous_Prospect_Resident_Flag

    ,CASE
        WHEN prior_kt.FINDIGS_APPLICANT_ID IS NOT NULL THEN CONCAT('Tenant: ',   prior_kt.statuses)
        WHEN prior_kp.FINDIGS_APPLICANT_ID IS NOT NULL THEN CONCAT('Prospect: ', prior_kp.statuses)
        ELSE 'No Match'
    END                                                     AS Previous_Prospect_Resident_Status
    ,opp.id                                                 AS Opportunity

    -- ETL Metadata
    ,GREATEST(NVL(ca.APPLICATION_COMPLETED_AT,'1900-01-01 00:00:00.000')
              ,NVL(ca.APPLICATION_CREATED_AT,'1900-01-01 00:00:00.000')
              ,NVL(ca.APPLICATION_LAST_UPDATED_AT,'1900-01-01 00:00:00.000')
              ,NVL(ca.APPLICATION_LAST_CHAT_AT,'1900-01-01 00:00:00.000')
              ,NVL(ca.APPLICATION_FEE_TRANSACTION_AT,'1900-01-01 00:00:00.000')
              ,NVL(kp.PROSPECT_MODIFIED_DATE,'1900-01-01 00:00:00.000')
              ,NVL(kp.PROSPECT_CREATED_DATE,'1900-01-01 00:00:00.000')
              ,NVL(kp.PRIMARY_APP_COMPLETED_DATE,'1900-01-01 00:00:00.000')
                )::TIMESTAMP_NTZ(9)                         AS Greatest_ETL_Inserted_Date
    ,CURRENT_USER()                                         AS ETL_Inserted_By

FROM RAW_FINDIGS_ETL.Applications AS ca
JOIN opp ON ca.Findigs_Group_id = opp.Findigs_Group_id__c
LEFT JOIN RAW_YARDI.KL_PROSPECT AS kp
    ON ca.pms_applicant_id = kp.prospect_id AND kp.prospect_id IS NOT NULL
LEFT JOIN RAW_YARDI.PROSPECT AS p
    ON ca.pms_applicant_id = p.scode
LEFT JOIN prior_kp ON prior_kp.FINDIGS_APPLICANT_ID = ca.FINDIGS_APPLICANT_ID
LEFT JOIN prior_kt ON prior_kt.FINDIGS_APPLICANT_ID = ca.FINDIGS_APPLICANT_ID

;

/*ROLLBACK*/
DROP VIEW IF EXISTS DV_STAGE.VW_LINK_CONTACT_APPLICANT;