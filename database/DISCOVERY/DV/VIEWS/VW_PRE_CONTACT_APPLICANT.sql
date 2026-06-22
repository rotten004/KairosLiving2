/*CHANGE*/
CREATE OR REPLACE VIEW DV.VW_PRE_CONTACT_APPLICANT AS 
SELECT sca.id                                                   AS "Id" 
      -- Applicant Credit & ID (from LINK)
      ,lca.Applicant_Assets_Liquid_Total                        AS "applicant_assets_liquid_total__c"
      ,lca.Applicant_Credit_Num_CRA_Warnings                    AS "applicant_credit_num_cra_warnings__c"
      ,lca.Applicant_Credit_Report_Provider                     AS "applicant_credit_report_provider__c"
      ,lca.Applicant_Credit_Score                               AS "applicant_credit_score__c"
      ,lca.Applicant_ID_Confidence_Score                        AS "applicant_id_confidence_score__c"
      ,lca.Applicant_ID_Issuing_State                           AS "applicant_id_issuing_state__c"
      
      -- Applicant Current Housing (from LINK)
      ,lca.Applicant_Current_Housing_Address_Line_1             AS "applicant_current_housing_address_line_1__c"
      ,lca.Applicant_Current_Housing_City                       AS "applicant_current_housing_city__c"
      ,lca.Applicant_Current_Housing_State                      AS "applicant_current_housing_state__c"
      ,lca.Applicant_Current_Housing_Zip                        AS "applicant_current_housing_zip__c"
      ,lca.Applicant_Current_Housing_Started_At                 AS "applicant_current_housing_started_at__c"
      ,lca.Applicant_Current_Housing_Type                       AS "applicant_current_housing_type__c"
      ,lca.Applicant_Current_Housing_Payment_Type               AS "applicant_current_housing_payment_type__c"
      ,lca.Applicant_Current_Housing_Payment_Respon             AS "applicant_current_housing_payment_respon__c"
      ,lca.Applicant_Current_Housing_Payment_Amount             AS "applicant_current_housing_payment_amount__c"
      ,lca.Applicant_Current_Housing_Total_Payment              AS "applicant_current_housing_total_payment__c"
      ,lca.Applicant_Current_Housing_Payment_Share              AS "applicant_current_housing_payment_share__c"
      
      -- Applicant Desired Move-In (from LINK)
      ,lca.Applicant_Desired_Move_In_Date                       AS "applicant_desired_move_in_date__c"
      
      -- Applicant Employment (from LINK)
      ,lca.Applicant_Employment_Employer_Name                   AS "applicant_employment_employer_name__c"
      ,lca.Applicant_Employment_Job_Title                       AS "applicant_employment_job_title__c"
      ,lca.Applicant_Employment_Payment_Frequency               AS "applicant_employment_payment_frequency__c"
      ,lca.Applicant_Employment_Start_Date                      AS "applicant_employment_start_date__c"
      ,lca.Applicant_Employment_Status                          AS "applicant_employment_status__c"
      
      -- Applicant Household (from LINK)
      ,lca.Applicant_Household_Num_Dependents                   AS "applicant_household_num_dependents__c"
      ,lca.Applicant_Household_Num_Pets                         AS "applicant_household_num_pets__c"
      ,lca.Applicant_Household_Num_Vehicles                     AS "applicant_household_num_vehicles__c"
      
      -- Applicant Income (from LINK)
      ,lca.Applicant_Income_Canonical                           AS "applicant_income_canonical__c"
      ,lca.Applicant_Income_Num_Sources                         AS "applicant_income_num_sources__c"
      ,lca.Applicant_Income_PM_Decision                         AS "applicant_income_pm_decision__c"
      ,lca.Applicant_Income_Self_Reported                       AS "applicant_income_self_reported__c"
      ,lca.Applicant_Income_Verified                            AS "applicant_income_verified__c"
      
      -- Applicant Status & Type (from LINK)
      ,lca.Applicant_Status                                     AS "applicant_status__c"
      ,lca.Applicant_Type                                       AS "applicant_type__c"
      
      -- Application Dates & Status (from LINK)
      ,TO_VARCHAR(
          CONVERT_TIMEZONE('America/Chicago','UTC',lca.Application_Completed_At::TIMESTAMP_NTZ),
          'YYYY-MM-DD"T"HH24:MI:SS".000Z"')                     AS "application_completed_at__c"
      ,TO_VARCHAR(
        CONVERT_TIMEZONE('America/Chicago','UTC',lca.Application_Created_At::TIMESTAMP_NTZ),
        'YYYY-MM-DD"T"HH24:MI:SS".000Z"')                       AS "application_created_at__c"
      ,TO_VARCHAR(
        CONVERT_TIMEZONE('America/Chicago','UTC',lca.Application_Last_Updated_At::TIMESTAMP_NTZ),
        'YYYY-MM-DD"T"HH24:MI:SS".000Z"')                       AS "application_last_updated_at__c"
      ,TO_VARCHAR(
        CONVERT_TIMEZONE('America/Chicago','UTC',lca.Application_Last_Chat_At::TIMESTAMP_NTZ),
        'YYYY-MM-DD"T"HH24:MI:SS".000Z"')                       AS "application_last_chat_at__c"
      
      -- Application Fees (from LINK)
      ,lca.Application_Fee                                      AS "application_Fee__c"
      ,lca.Application_Fee_Amount_Refunded                      AS "application_fee_amount_refunded__c"
      ,lca.Application_Fee_Is_Waived                            AS "application_fee_is_waived__c"
      ,TO_VARCHAR(
        CONVERT_TIMEZONE('America/Chicago','UTC',lca.Application_Fee_Transaction_At::TIMESTAMP_NTZ),
        'YYYY-MM-DD"T"HH24:MI:SS".000Z"')                       AS "application_fee_transaction_at__c"
      ,lca.Application_Fee_Is_Any_Refunded                      AS "application_fee_is_any_refunded__c"
      ,lca.Application_Fee_PM_Revenue                           AS "application_fee_pm_revenue__c"
      
      -- Application Connectivity & Docs (from LINK)
      ,lca.Application_Has_Connected_Bank                       AS "application_has_connected_bank__c"
      ,lca.Application_Has_Connected_Payroll                    AS "application_has_connected_payroll__c"
      ,lca.Application_Has_Linked_Accounts                      AS "application_has_linked_accounts__c"
      ,lca.Application_Has_Uploaded_Docs                        AS "application_has_uploaded_docs__c"
      
      -- Application Income & Review (from LINK)
      ,lca.Application_Income_Method                            AS "application_income_method__c"
      ,lca.Application_Is_Manual_Review                         AS "application_is_manual_review__c"
      
      -- Application Topic Completion (from LINK)
      ,lca.Application_Is_Topic_Complete_Financial              AS "application_is_topic_complete_financial__c"
      ,lca.Application_Is_Topic_Complete_Housing_Hi             AS "application_is_topic_complete_housing_hi__c"
      ,lca.Application_Is_Topic_Complete_IDV                    AS "application_is_topic_complete_idv__c"
      ,lca.Application_Is_Topic_Complete_Pet_Verifi             AS "application_is_topic_complete_pet_verifi__c"
      ,lca.Application_Is_Topic_Complete_Your_House             AS "application_is_topic_complete_your_house__c"
      ,lca.Application_Topics_Progress                          AS "application_topics_progress__c"
      
      -- Application Recommendations (from LINK)
      ,lca.Application_Recommendation_Due_To_Crimin             AS "application_recommendation_due_to_crimin__c"
      ,lca.Application_Recommendation_Due_To_Evicti             AS "application_recommendation_due_to_evicti__c"
      
      -- PMS Integration (from LINK)
      ,lca.PMS_Applicant_ID                                     AS "pms_applicant_id__c"
      ,lca.PMS_Application_URL                                  AS "pms_application_url__c"
      ,lca.Findigs_Group_ID                                     AS "findigs_group_id__c"
      ,lca.Findigs_Applicant_ID                                 AS "findigs_applicant_id__c"
      
      -- Yardi Fields (from LINK)
      ,lca.Yardi_Prospect_Code                                  AS "Yardi_Prospect_Code__c"
      ,lca.Yardi_Prospect_Hmy                                   AS "Yardi_Prospect_Hmy__c"
      ,lca.Guest_Card_Status                                    AS "Guest_Card_Status__c"
      ,lca.Is_Primary_Applicant                                 AS "Is_Primary_Applicant__c"
      ,lca.SSN                                                  AS "SSN__c"
      ,lca.Date_of_Birth                                        AS "Date_of_Birth__c"
      ,lca.Employer_Name                                        AS "Employer_Name__c"
      ,lca.Job_Title                                            AS "Job_Title__c"
      ,lca.Employer_Phone                                       AS "Employer_Phone__c"
      ,lca.Salary_Amount                                        AS "Salary_Amount__c"
      ,lca.Emergency_Contact_Name                               AS "Emergency_Contact_Name__c"
      ,lca.Emergency_Contact_Phone                              AS "Emergency_Contact_Phone__c"

      -- Previous Prospect/Resident Tracking (from LINK)
      ,lca.Previous_Prospect_Resident_Flag                      AS "Previous_Prospect_Resident_Flag__c"
      ,lca.Previous_Prospect_Resident_Status                    AS "Previous_Prospect_Resident_Status__c"
      
      -- Salesforce-only fields (from SALESFORCE)
      ,'001Qi00001J1Y7RIAV'                                     AS "AccountId"
      ,lca.Applicant_First_Name                                 AS "FirstName"
      ,lca.Applicant_Last_Name                                  AS "LastName"
      ,lca.Opportunity                                          AS "Opportunity__c"
      ---------------------------------------------------------------------------------
      -- FOR TESTING ONLY - REPLACE ACTUAL CONTACT INFORMATION WITH DUMMY DATA --
      ---------------------------------------------------------------------------------
      ,lca.Applicant_Phone_Number                               AS "Phone"
      ,lca.Applicant_Email                                      AS "Email"
      --  ,'5555555555'                                           AS "Phone"
      --  ,'test@example.com'                                     AS "Email"
      ---------------------------------------------------------------------------------
      -- FOR TESTING ONLY - REPLACE ACTUAL CONTACT INFORMATION WITH DUMMY DATA --
      ---------------------------------------------------------------------------------
      
      ,lca.etl_inserted_date
  
  FROM DV.LINK_CONTACT_APPLICANT AS lca 
  LEFT JOIN SALESFORCE.CONTACT_APPLICANT AS sca
    ON (
      (sca.findigs_applicant_id__c IS NOT NULL AND sca.findigs_applicant_id__c = lca.Findigs_Applicant_ID)
      OR (sca.findigs_applicant_id__c IS NULL AND sca.pms_applicant_id__c = lca.PMS_Applicant_ID)
    ) AND sca.is_current = TRUE
---------------------------------------------------------------------------------
-- FOR TESTING ONLY - FILTER BY STATE --
---------------------------------------------------------------------------------
-- WHERE lca.Unit_State = 'FL'
-- FOR TESTING ONLY - FILTER BY STATE --

    QUALIFY ROW_NUMBER() OVER (PARTITION BY lca.Findigs_Applicant_ID ORDER BY lca.etl_inserted_date DESC) = 1
;

/*ROLLBACK*/
DROP VIEW IF EXISTS DV.VW_PRE_CONTACT_APPLICANT;