/*CHANGE*/
CREATE OR REPLACE TABLE SALESFORCE.CONTACT_APPLICANT (
    TABLE_KEY                                       VARCHAR(40) NOT NULL
    ,ID                                             VARCHAR(50) NOT NULL
    ,ISDELETED                                      BOOLEAN
    ,MASTERRECORDID                                 VARCHAR(50)
    ,ACCOUNTID                                      VARCHAR(50)
    ,LASTNAME                                       VARCHAR(255)
    ,FIRSTNAME                                      VARCHAR(255)
    ,SALUTATION                                     VARCHAR(50)
    ,MIDDLENAME                                     VARCHAR(100)
    ,SUFFIX                                         VARCHAR(50)
    ,NAME                                           VARCHAR(255)
    ,MAILINGSTREET                                  VARCHAR(500)
    ,MAILINGCITY                                    VARCHAR(100)
    ,MAILINGSTATE                                   VARCHAR(100)
    ,MAILINGPOSTALCODE                              VARCHAR(50)
    ,MAILINGCOUNTRY                                 VARCHAR(100)
    ,MAILINGLATITUDE                                NUMBER(18,6)
    ,MAILINGLONGITUDE                               NUMBER(18,6)
    ,MAILINGGEOCODEACCURACY                         VARCHAR(50)
    ,PHONE                                          VARCHAR(50)
    ,FAX                                            VARCHAR(50)
    ,MOBILEPHONE                                    VARCHAR(50)
    ,REPORTSTOID                                    VARCHAR(50)
    ,EMAIL                                          VARCHAR(255)
    ,TITLE                                          VARCHAR(255)
    ,DEPARTMENT                                     VARCHAR(255)
    ,OWNERID                                        VARCHAR(50)
    ,CREATEDDATE                                    TIMESTAMP_NTZ(9)
    ,CREATEDBYID                                    VARCHAR(50)
    ,LASTMODIFIEDDATE                               TIMESTAMP_NTZ(9)
    ,LASTMODIFIEDBYID                               VARCHAR(50)
    ,SYSTEMMODSTAMP                                 TIMESTAMP_NTZ(9)
    ,LASTACTIVITYDATE                               DATE
    ,LASTCUREQUESTDATE                              TIMESTAMP_NTZ(9)
    ,LASTCUUPDATEDATE                               TIMESTAMP_NTZ(9)
    ,LASTVIEWEDDATE                                 TIMESTAMP_NTZ(9)
    ,LASTREFERENCEDDATE                             TIMESTAMP_NTZ(9)
    ,EMAILBOUNCEDREASON                             VARCHAR(500)
    ,EMAILBOUNCEDDATE                               TIMESTAMP_NTZ(9)
    ,ISEMAILBOUNCED                                 BOOLEAN
    ,PHOTOURL                                       VARCHAR(1000)
    ,JIGSAW                                         VARCHAR(100)
    ,JIGSAWCONTACTID                                VARCHAR(100)
    ,INDIVIDUALID                                   VARCHAR(50)
    ,pi__campaign__c                                VARCHAR(255)
    ,pi__comments__c                                VARCHAR(5000)
    ,pi__conversion_date__c                         TIMESTAMP_NTZ(9)
    ,pi__created_date__c                            TIMESTAMP_NTZ(9)
    ,pi__first_activity__c                          TIMESTAMP_NTZ(9)
    ,pi__first_touch_url__c                         VARCHAR(1000)
    ,pi__first_search_term__c                       VARCHAR(500)
    ,pi__first_search_type__c                       VARCHAR(255)
    ,pi__grade__c                                   VARCHAR(50)
    ,pi__pardot_hard_bounced__c                     BOOLEAN
    ,pi__last_activity__c                           TIMESTAMP_NTZ(9)
    ,pi__pardot_last_scored_at__c                   TIMESTAMP_NTZ(9)
    ,pi__notes__c                                   VARCHAR(5000)
    ,pi__score__c                                   NUMBER(18,2)
    ,pi__url__c                                     VARCHAR(1000)
    ,applicant_assets_liquid_total__c               NUMBER(18,2)
    ,applicant_credit_num_cra_warnings__c           NUMBER(18,0)
    ,applicant_credit_report_provider__c            VARCHAR(255)
    ,applicant_credit_score__c                      NUMBER(18,0)
    ,applicant_current_housing_address_line_1__c    VARCHAR(500)
    ,applicant_current_housing_city__c              VARCHAR(255)
    ,applicant_current_housing_payment_amount__c    NUMBER(18,2)
    ,applicant_current_housing_payment_respon__c    VARCHAR(255)
    ,applicant_current_housing_payment_share__c     NUMBER(18,2)
    ,applicant_current_housing_payment_type__c      VARCHAR(255)
    ,applicant_current_housing_started_at__c        DATE
    ,applicant_current_housing_state__c             VARCHAR(100)
    ,applicant_current_housing_total_payment__c     NUMBER(18,2)
    ,applicant_current_housing_type__c              VARCHAR(255)
    ,applicant_current_housing_zip__c               VARCHAR(50)
    ,applicant_desired_move_in_date__c              DATE
    ,applicant_employment_employer_name__c          VARCHAR(500)
    ,applicant_employment_job_title__c              VARCHAR(255)
    ,applicant_employment_payment_frequency__c      VARCHAR(255)
    ,applicant_employment_start_date__c             DATE
    ,applicant_employment_status__c                 VARCHAR(255)
    ,applicant_household_num_dependents__c          NUMBER(18,0)
    ,applicant_household_num_pets__c                NUMBER(18,0)
    ,applicant_household_num_vehicles__c            NUMBER(18,0)
    ,applicant_id_confidence_score__c               NUMBER(18,2)
    ,applicant_id_issuing_state__C                  VARCHAR(100)
    ,applicant_income_canonical__c                  NUMBER(18,2)
    ,applicant_income_num_sources__c                NUMBER(18,0)
    ,applicant_income_pm_decision__c                VARCHAR(255)
    ,applicant_income_self_reported__c              NUMBER(18,2)
    ,applicant_income_verified__c                   NUMBER(18,2)
    ,applicant_status__c                            VARCHAR(255)
    ,applicant_type__c                              VARCHAR(255)
    ,application_completed_at__c                    TIMESTAMP_NTZ(9)
    ,application_created_at__c                      TIMESTAMP_NTZ(9)
    ,application_Fee__c                             NUMBER(18,2)
    ,application_fee_amount_refunded__c             NUMBER(18,2)
    ,application_fee_is_waived__c                   BOOLEAN
    ,application_fee_transaction_at__c              TIMESTAMP_NTZ(9)
    ,application_fee_is_any_refunded__C             BOOLEAN
    ,application_has_connected_bank__c              BOOLEAN
    ,application_has_connected_payroll__c           BOOLEAN
    ,application_has_linked_accounts__c             BOOLEAN
    ,application_has_uploaded_docs__c               BOOLEAN
    ,application_income_method__c                   VARCHAR(255)
    ,application_is_manual_review__c                BOOLEAN
    ,application_is_topic_complete_financial__c     BOOLEAN
    ,application_is_topic_complete_housing_hi__c    BOOLEAN
    ,application_is_topic_complete_idv__c           BOOLEAN
    ,application_is_topic_complete_pet_verifi__c    BOOLEAN
    ,application_is_topic_complete_your_house__c    BOOLEAN
    ,application_last_chat_at__C                    TIMESTAMP_NTZ(9)
    ,application_last_updated_at__c                 TIMESTAMP_NTZ(9)
    ,application_recommendation_due_to_crimin__c    VARCHAR(255)
    ,application_recommendation_due_to_evicti__c    VARCHAR(255)
    ,application_topics_progress__c                 VARCHAR(1000)
    ,application_fee_pm_revenue__c                  NUMBER(18,2)
    ,pi__conversion_object_name__c                  VARCHAR(255)
    ,pi__conversion_object_type__c                  VARCHAR(255)
    ,pi__utm_campaign__c                            VARCHAR(500)
    ,pi__utm_content__c                             VARCHAR(500)
    ,pi__utm_medium__c                              VARCHAR(255)
    ,pi__utm_source__c                              VARCHAR(255)
    ,pi__utm_term__c                                VARCHAR(500)
    ,last_email_sent_date__c                        DATE
    ,pi__needs_score_synced__c                      BOOLEAN
    ,pms_applicant_id__c                            VARCHAR(255)
    ,pms_application_url__c                         VARCHAR(1000)
    ,findigs_group_id__c                            VARCHAR(255)
    ,Lead__c                                        VARCHAR(255)
    ,Guest_Card_Status__c                           VARCHAR(255)
    ,Yardi_Prospect_Hmy__c                          NUMBER(18,0)
    ,Yardi_Prospect_Code__c                         VARCHAR(255)
    ,Previous_Prospect_Resident_Flag__c             BOOLEAN
    ,Previous_Prospect_Resident_Status__c           VARCHAR(255)
    ,Findigs_Applicant_ID__c                        VARCHAR(255)
    ,Opportunity__c                                 VARCHAR(255)
    ,SSN__c                                         VARCHAR(50)
    ,Date_of_Birth__c                               DATE
    ,Employer_Name__c                               VARCHAR(255)
    ,Job_Title__c                                   VARCHAR(255)
    ,Employer_Phone__c                              VARCHAR(50)
    ,Salary_Amount__c                               NUMBER(18,2)
    ,Emergency_Contact_Name__c                      VARCHAR(255)
    ,Emergency_Contact_Phone__c                     VARCHAR(50)

    ,ETL_INSERTED_DATE                              TIMESTAMP_NTZ(9) NOT NULL
    ,ETL_INSERTED_BY                                VARCHAR(100) NOT NULL
    ,IS_CURRENT                                     BOOLEAN NOT NULL
    ,ETL_TASK_KEY                                   NUMBER(38,0) NOT NULL
    ,HASH_DIFF_KEY                                  VARCHAR(40) NOT NULL
    ,CONSTRAINT PK_SALESFORCE_CONTACT_APPLICANT PRIMARY KEY(TABLE_KEY)
    ,CONSTRAINT AK1_SALESFORCE_CONTACT_APPLICANT UNIQUE(ID, ETL_INSERTED_DATE)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS SALESFORCE.CONTACT_APPLICANT;