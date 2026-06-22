/*CHANGE*/
CREATE OR REPLACE TABLE SALESFORCE.OPPORTUNITY_APPLICANT (
    TABLE_KEY                               VARCHAR(40) NOT NULL
    ,ID                                     VARCHAR(50) NOT NULL
    ,NAME                                   VARCHAR(255)
    ,ACCOUNTID                              VARCHAR(50)
    ,AMOUNT                                 NUMBER(18,2)
    ,CONTRACTID                             VARCHAR(50)
    ,CREATEDBYID                            VARCHAR(255)
    ,CREATEDDATE                            TIMESTAMP_NTZ(9)
    ,CLOSEDATE                              DATE
    ,DESCRIPTION                            VARCHAR(10000)
    ,EXPECTEDREVENUE                        NUMBER(18,2)
    ,FORECASTCATEGORYNAME                   VARCHAR(255)
    ,LASTMODIFIEDBYID                       VARCHAR(255)
    ,LASTMODIFIEDDATE                       TIMESTAMP_NTZ(9)
    ,NEXTSTEP                               VARCHAR(255)
    ,OWNERID                                VARCHAR(255)
    ,RECORDTYPEID                           VARCHAR(255)
    ,CAMPAIGNID                             VARCHAR(255)
    ,PROBABILITY                            NUMBER(18,2)
    ,TOTALOPPORTUNITYQUANTITY               NUMBER(18,2)
    ,STAGENAME                              VARCHAR(255)
    ,TYPE                                   VARCHAR(255)
    ,FINDIGS_GROUP_ID__c                    VARCHAR(255)
    ,FINDIGS_UNIT_ID__c                     VARCHAR(255)
    ,UNIT_INVESTOR_CODE__c                  VARCHAR(255)
    ,UNIT_INVESTOR_NAME__c                  VARCHAR(255)
    ,UNIT_INVESTOR_TAG__c                   VARCHAR(255)
    ,APPLICANT_COUNT__c                     NUMBER(18,2)
    ,APPLICANT_NAMES__c                     VARCHAR(5000)
    ,APPLICANT_EMAILS__c                    VARCHAR(5000)
    ,APPLICANT_PHONES__c                    VARCHAR(5000)
    ,GROUP_HAS_GUARANTORS__c                BOOLEAN
    ,GROUP_DESIRED_MOVE_IN_DATE__c          DATE
    ,GROUP_INTENT__c                        VARCHAR(255)
    ,GROUP_STATUS__c                        VARCHAR(255)
    ,GROUP_WORKFLOW_STATUS__c               VARCHAR(255)
    ,GROUP_WORKFLOW_STATUS_AT__c            TIMESTAMP_NTZ(9)
    ,GROUP_REVIEW_URL__c                    VARCHAR(1000)
    ,LAST_GROUP_CHAT_MESSAGE_AT__c          TIMESTAMP_NTZ(9)
    ,GROUP_DECLINE_REASONS__c               VARCHAR(5000)
    ,GROUP_RECOMMENDATION__c                VARCHAR(5000)
    ,GROUP_COMMENTS__c                      VARCHAR(5000)
    ,GROUP_IS_SUBMITTED__c                  BOOLEAN
    ,GROUP_IS_PENDING_REVIEW__c             BOOLEAN
    ,GROUP_IS_APPROVED__c                   BOOLEAN
    ,GROUP_IS_DECLINED__c                   BOOLEAN
    ,GROUP_IS_CANCELLED__c                  BOOLEAN
    ,GROUP_IS_PASSED__c                     BOOLEAN
    ,GROUP_IS_DECISIONED__c                 BOOLEAN
    ,GROUP_ASSIGNEE_INITIAL_NAME__c         VARCHAR(255)
    ,GROUP_ASSIGNEE_INITIAL_EMAIL__c        VARCHAR(255)
    ,GROUP_ASSIGNED_INITIAL_AT__c           TIMESTAMP_NTZ(9)
    ,GROUP_ASSIGNEE_LATEST_NAME__c          VARCHAR(255)
    ,GROUP_ASSIGNEE_LATEST_EMAIL__c         VARCHAR(255)
    ,GROUP_ASSIGNED_LATEST_AT__c            TIMESTAMP_NTZ(9)
    ,PMS_UNIT_ID__c                         VARCHAR(255)
    ,PMS_UNIT_NAME__c                       VARCHAR(255)
    ,HOUSEHOLD_INCOME_CANONICAL__c          NUMBER(18,2)
    ,GROUP_SUBMITTED_AT__c                  TIMESTAMP_NTZ(9)
    ,GROUP_PENDING_REVIEW_AT__c             TIMESTAMP_NTZ(9)
    ,GROUP_LAST_CONVERTED_TO_TENANT_AT__c   TIMESTAMP_NTZ(9)
    ,GROUP_DECISIONED_AT__c                 TIMESTAMP_NTZ(9)
    ,GROUP_CREATED_AT__c                    TIMESTAMP_NTZ(9)
    ,TIME_TAGGING_HOURS__c                  NUMBER(18,2)
    ,TIME_TO_DECISION_HOURS__c              NUMBER(18,2)
    ,TIME_TOTAL_PROCESS_HOURS__c            NUMBER(18,2)
    ,TIME_TO_SUBMISSION_HOURS__c            NUMBER(18,2)
    ,WORKING_TIME_TAGGING_HOURS__c          NUMBER(18,2)
    ,WORKING_TIME_TO_DECISION_HOURS__c      NUMBER(18,2)
    ,WORKING_TIME_TOTAL_PROCESS_HOURS__c    NUMBER(18,2)
    ,DESIRED_PROPERTY__c                    VARCHAR(255)
    ,FINDIGS_LISTING_ID__c                  VARCHAR(255)
    ,FINDIGS_PORTFOLIO_ID__c                VARCHAR(255)
    ,FINDIGS_COMPANY_ID__c                  VARCHAR(255)
    ,PORTFOLIO_NAME__c                      VARCHAR(255)
    ,COMPANY_NAME__c                        VARCHAR(255)
    ,PROPERTY_NAME__c                       VARCHAR(255)
    ,PMS_PROPERTY_NAME__c                   VARCHAR(255)
    ,UNIT_DESCRIPTION__c                    VARCHAR(5000)
    ,Applicant_Type__c                      VARCHAR(255)
    ,Waitlisted__c                          BOOLEAN
    ,Additions_to_Lease_Agreement__c        VARCHAR(5000)
    ,Move_In_Date__c                        DATE
    ,Lease_Term_Months__c                   NUMBER(18,0)
    ,Quoted_Rent__c                         NUMBER(18,2)
    ,Property_Extension_Fee__c              NUMBER(18,2) 	
    ,Deposit_Type__c                        VARCHAR(255)
    ,Deposit_Amount_Traditional__c          NUMBER(18,2)
    ,Deposit_Bond_Value_Alternate__c        NUMBER(18,2)
    ,Deposit_Amount_Deferred__c             NUMBER(18,2)
    ,Market_Concession__c                   VARCHAR(255)
    ,Waived_Move_In_Fee__c                  BOOLEAN
    ,Waived_Pet_Rent__c                     VARCHAR(255)
    ,Monthly_Fence_Payment__c               NUMBER(18,2)
    ,Fence_Payment_Start_Date__c            DATE
    ,Fence_Payment_End_Date__c              DATE
    ,Housing_Authority__c                   VARCHAR(255)
    ,Estimated_Max_Payment__c               NUMBER(18,2)
    ,RTA_Submitted_Date__c                  DATE
    ,Rent_Determination__c                  NUMBER(18,2)
    ,Inspection_Frequency__c                VARCHAR(255)
    ,Inspection_Date__c                     DATE
    ,Cancel_Reason__c                       VARCHAR(255)
    ,Payment_Made__c                        NUMBER(18,2)
    ,Lease_Start_Date__c                    DATE
    ,Lease_End_Date__c                      DATE
    ,Cross_Sell__c                          BOOLEAN
    ,Follow_Up_Date__c                      DATE
    ,Rent_to_Income__c                      NUMBER(18,2)
    ,Approval_Amount__c                     NUMBER(21,2)
    ,Applied_Concessions__c                 VARCHAR(5000)
    ,Proration_Rate__c                      NUMBER(18,2)
    ,First_Months_Rent_Prorated__c          NUMBER(18,2)
    ,Balance_Rent_Type__c                   VARCHAR(255)
    ,Balance_First_Months_Rent__c           NUMBER(18,2)
    ,Balance_Other_Charges_Type__c          VARCHAR(255)
    ,Balance_Specials_Adjustments__c        NUMBER(18,2)
    ,Amenity_Fee__c                         NUMBER(18,2)
    ,Amenity_Fee_Type__c                    VARCHAR(255)
    ,Deferred_Deposit_Payment__c            NUMBER(18,2)
    ,Balance_Due_Within_24_Hours__c         NUMBER(18,2)
    ,Total_Move_In_Balance_Due__c           NUMBER(18,2)
    ,Pet_Fee__c                             NUMBER(18,2)
    ,Pet_Rent__c                            NUMBER(18,2)
    -- New Fields   
    ,Bond__c                                VARCHAR(255)
    ,Proof_of_Utilities_Recorded__c         VARCHAR(255)
    ,Proof_of_Alternate_Deposit_Confirmed__c VARCHAR(255)
    ,Total_Due_at_Move_In__c                NUMBER(18,2)
    ,Move_In_Requirements_Met__c            BOOLEAN

    ,ETL_INSERTED_DATE                      TIMESTAMP_NTZ(9) NOT NULL
    ,ETL_INSERTED_BY                        VARCHAR(100) NOT NULL
    ,IS_CURRENT                             BOOLEAN NOT NULL
    ,ETL_TASK_KEY                           NUMBER(38,0) NOT NULL
    ,HASH_DIFF_KEY                          VARCHAR(40) NOT NULL
    ,CONSTRAINT PK_SALESFORCE_OPPORTUNITY_APPLICANT PRIMARY KEY(TABLE_KEY)
    ,CONSTRAINT AK1_SALESFORCE_OPPORTUNITY_APPLICANT UNIQUE(ID, ETL_INSERTED_DATE)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS SALESFORCE.OPPORTUNITY_APPLICANT;