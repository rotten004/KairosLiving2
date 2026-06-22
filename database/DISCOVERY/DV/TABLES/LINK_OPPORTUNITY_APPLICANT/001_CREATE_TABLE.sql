/*CHANGE*/
CREATE OR REPLACE TABLE DV.LINK_OPPORTUNITY_APPLICANT (
    Opportunity_Applicant_Key               VARCHAR(50)         NOT NULL
   -- Primary identifiers from Findigs Groups
   ,Findigs_Group_ID                        VARCHAR(255)        NOT NULL
   ,Findigs_Listing_ID                      VARCHAR(255)
   ,Findigs_Unit_ID                         VARCHAR(255)
   ,Findigs_Portfolio_ID                    VARCHAR(255)
   ,Findigs_Company_ID                      VARCHAR(255)
   
   -- Salesforce identifiers
   ,Salesforce_Opportunity_ID               VARCHAR(50)
   ,Opportunity_Name                        VARCHAR(255)
   ,Account_ID                              VARCHAR(50)
   ,Record_Type_ID                          VARCHAR(255)
   ,Owner_ID                                VARCHAR(255)
   
   -- Property/Unit information from Findigs
   ,Portfolio_Name                          VARCHAR(255)
   ,Company_Name                            VARCHAR(255)
   ,Property_Name                           VARCHAR(255)
   ,Unit_Investor_Code                      VARCHAR(255)
   ,Unit_Investor_Name                      VARCHAR(255)
   ,Unit_Investor_Tag                       VARCHAR(255)
   ,PMS_Unit_ID                             VARCHAR(255)
   ,PMS_Unit_Name                           VARCHAR(255)
   ,PMS_Property_Name                       VARCHAR(255)
   ,Unit_Description                        VARCHAR(255)
   
   -- Applicant information from Findigs
   ,Applicant_Count                         NUMBER(38,0)
   ,Applicant_Names                         VARCHAR(255)
   ,Applicant_Emails                        VARCHAR(255)
   ,Applicant_Phones                        VARCHAR(255)
   ,Group_Has_Guarantors                    BOOLEAN
   ,Household_Income_Canonical              NUMBER(38,0)
   
   -- Application dates and workflow from Findigs
   ,Group_Desired_Move_In_Date              DATE
   ,Group_Intent                            VARCHAR(255)
   ,Group_Status                            VARCHAR(255)
   ,Group_Workflow_Status                   VARCHAR(255)
   ,Group_Workflow_Status_At                TIMESTAMP_NTZ(9)
   ,Group_Review_URL                        VARCHAR(255)
   ,Last_Group_Chat_Message_At              TIMESTAMP_NTZ(9)
   ,Group_Decline_Reasons                   VARCHAR(255)
   ,Group_Recommendation                    VARCHAR(255)
   ,Group_Comments                          VARCHAR(5000)
   
   -- Application status flags from Findigs
   ,Group_Is_Submitted                      BOOLEAN
   ,Group_Is_Pending_Review                 BOOLEAN
   ,Group_Is_Approved                       BOOLEAN
   ,Group_Is_Declined                       BOOLEAN
   ,Group_Is_Cancelled                      BOOLEAN
   ,Group_Is_Passed                         BOOLEAN
   ,Group_Is_Decisioned                     BOOLEAN
   
   -- Assignee information from Findigs
   ,Group_Assignee_Initial_Name             VARCHAR(255)
   ,Group_Assignee_Initial_Email            VARCHAR(255)
   ,Group_Assigned_Initial_At               TIMESTAMP_NTZ(9)
   ,Group_Assignee_Latest_Name              VARCHAR(255)
   ,Group_Assignee_Latest_Email             VARCHAR(255)
   ,Group_Assigned_Latest_At                TIMESTAMP_NTZ(9)
   
   -- Time metrics from Findigs
   ,Group_Submitted_At                      TIMESTAMP_NTZ(9)
   ,Group_Pending_Review_At                 TIMESTAMP_NTZ(9)
   ,Group_Last_Converted_To_Tenant_At       TIMESTAMP_NTZ(9)
   ,Group_Decisioned_At                     TIMESTAMP_NTZ(9)
   ,Group_Created_At                        TIMESTAMP_NTZ(9)
   ,Time_Tagging_Hours                      NUMBER(18,2)
   ,Time_To_Decision_Hours                  NUMBER(18,2)
   ,Time_Total_Process_Hours                NUMBER(18,2)
   ,Time_To_Submission_Hours                NUMBER(18,2)
   ,Working_Time_Tagging_Hours              NUMBER(18,2)
   ,Working_Time_To_Decision_Hours          NUMBER(18,2)
   ,Working_Time_Total_Process_Hours        NUMBER(18,2)

   -- Prospect Code
   ,PMS_Applicant_ID                       VARCHAR(255)

   -- Fields from KL_PROSPECT (using parent record if hparent > 0, otherwise child record)
   ,KL_Prospect_HProspect                  NUMBER(18,0)
   ,KL_Prospect_ID                         VARCHAR(255)
   ,KL_Prospect_First_Name                 VARCHAR(255)
   ,KL_Prospect_Last_Name                  VARCHAR(255)
   ,KL_Prospect_Email                      VARCHAR(255)
   ,KL_Prospect_Cell                       VARCHAR(255)
   ,KL_Prospect_Status                     VARCHAR(255)
   ,KL_Prospect_Application_Date           TIMESTAMP_NTZ(9)
   ,KL_Prospect_Approved_Date              TIMESTAMP_NTZ(9)
   ,KL_Prospect_Denied_Date                TIMESTAMP_NTZ(9)
   ,KL_Prospect_Canceled_Date              TIMESTAMP_NTZ(9)
   ,KL_Prospect_HParent                    NUMBER(18,0)
   ,KL_Prospect_Has_Parent                 NUMBER(1,0)

   -- Tenant payment data from KL_TRANSACTIONS_RECEIPTS
   ,Resident_Status                        VARCHAR(255)
   ,Payment_Made                           NUMBER(21,2)
   ,Move_In_Amount_Due                     NUMBER(21,2)

   -- Opportunity Stage (derived)
   ,OppStage                               VARCHAR(255)

   ,Desired_Property                       VARCHAR(50)
   ,Approval_Amount                        NUMBER(21,2)
   ,Applicant_Type                         VARCHAR(255)
   ,Lease_Signed                           TIMESTAMP_NTZ(9)

   -- Begin New Fields
   ,Bond                                   NUMBER(21,2)
   ,Proof_of_Utilities_Recorded            VARCHAR(255)
   ,Proof_of_Alternate_Deposit_Confirmed   VARCHAR(255)
   ,Total_Due_at_Move_In                   NUMBER(21,2)
   ,Move_In_Requirements_Met               BOOLEAN
   ,Move_In_Date                           DATE
    -- End New Fields

   -- ETL metadata
   ,etl_inserted_date                       TIMESTAMP_NTZ(9)    NOT NULL
   ,etl_inserted_by                         VARCHAR(100)        NOT NULL
   ,etl_task_key                            NUMBER(38,0)        NOT NULL
   ,hash_diff_key                           VARCHAR(40)         NOT NULL

   ,CONSTRAINT pk_lnk_opportunity_applicant PRIMARY KEY (Opportunity_Applicant_Key)
   ,CONSTRAINT ak_lnk_opportunity_applicant UNIQUE (Findigs_Group_ID)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS DV.LNK_OPPORTUNITY_APPLICANT;