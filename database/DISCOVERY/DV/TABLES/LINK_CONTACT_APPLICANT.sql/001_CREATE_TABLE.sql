/*CHANGE*/
CREATE OR REPLACE TABLE DV.LINK_CONTACT_APPLICANT (
    Contact_Applicant_Key                               VARCHAR(50)         NOT NULL
   ,PMS_Applicant_ID                                    VARCHAR(255)
   
   -- Applicant Credit & ID
   ,Applicant_Assets_Liquid_Total                       NUMBER(18,2)
   ,Applicant_Credit_Num_CRA_Warnings                   NUMBER(18,0)
   ,Applicant_Credit_Report_Provider                    VARCHAR(255)
   ,Applicant_Credit_Score                              NUMBER(18,0)
   ,Applicant_ID_Confidence_Score                       NUMBER(18,2)
   ,Applicant_ID_Issuing_State                          VARCHAR(100)
   
   -- Applicant Current Housing
   ,Applicant_Current_Housing_Address_Line_1            VARCHAR(500)
   ,Applicant_Current_Housing_City                      VARCHAR(255)
   ,Applicant_Current_Housing_State                     VARCHAR(100)
   ,Applicant_Current_Housing_Zip                       VARCHAR(50)
   ,Applicant_Current_Housing_Started_At                DATE
   ,Applicant_Current_Housing_Type                      VARCHAR(255)
   ,Applicant_Current_Housing_Payment_Type              VARCHAR(255)
   ,Applicant_Current_Housing_Payment_Respon            VARCHAR(255)
   ,Applicant_Current_Housing_Payment_Amount            NUMBER(18,2)
   ,Applicant_Current_Housing_Total_Payment             NUMBER(18,2)
   ,Applicant_Current_Housing_Payment_Share             NUMBER(18,2)
   
   -- Applicant Desired Move-In
   ,Applicant_Desired_Move_In_Date                      DATE

   -- Applicant Contact Information
   ,Applicant_Full_Name                                 VARCHAR(500)
   ,Applicant_First_Name                                VARCHAR(255)
   ,Applicant_Last_Name                                 VARCHAR(255)
   ,Applicant_Email                                     VARCHAR(255)
   ,Applicant_Phone_Number                              VARCHAR(50)
   
   -- Applicant Employment
   ,Applicant_Employment_Employer_Name                  VARCHAR(500)
   ,Applicant_Employment_Job_Title                      VARCHAR(255)
   ,Applicant_Employment_Payment_Frequency              VARCHAR(255)
   ,Applicant_Employment_Start_Date                     DATE
   ,Applicant_Employment_Status                         VARCHAR(255)
   
   -- Applicant Household
   ,Applicant_Household_Num_Dependents                  NUMBER(18,0)
   ,Applicant_Household_Num_Pets                        NUMBER(18,0)
   ,Applicant_Household_Num_Vehicles                    NUMBER(18,0)
   
   -- Applicant Income
   ,Applicant_Income_Canonical                          NUMBER(18,2)
   ,Applicant_Income_Num_Sources                        NUMBER(18,0)
   ,Applicant_Income_PM_Decision                        NUMBER(18,2)
   ,Applicant_Income_Self_Reported                      NUMBER(18,2)
   ,Applicant_Income_Verified                           NUMBER(18,2)
   
   -- Applicant Status & Type
   ,Applicant_Status                                    VARCHAR(255)
   ,Applicant_Type                                      VARCHAR(255)
   
   -- Application Dates & Status
   ,Application_Completed_At                            TIMESTAMP_NTZ(9)
   ,Application_Created_At                              TIMESTAMP_NTZ(9)
   ,Application_Last_Updated_At                         TIMESTAMP_NTZ(9)
   ,Application_Last_Chat_At                            TIMESTAMP_NTZ(9)
   
   -- Application Fees
   ,Application_Fee                                     NUMBER(18,2)
   ,Application_Fee_Amount_Refunded                     NUMBER(18,2)
   ,Application_Fee_Is_Waived                           BOOLEAN
   ,Application_Fee_Transaction_At                      TIMESTAMP_NTZ(9)
   ,Application_Fee_Is_Any_Refunded                     BOOLEAN
   ,Application_Fee_PM_Revenue                          NUMBER(18,2)
   
   -- Application Connectivity & Docs
   ,Application_Has_Connected_Bank                      BOOLEAN
   ,Application_Has_Connected_Payroll                   BOOLEAN
   ,Application_Has_Linked_Accounts                     BOOLEAN
   ,Application_Has_Uploaded_Docs                       BOOLEAN
   
   -- Application Income & Review
   ,Application_Income_Method                           VARCHAR(255)
   ,Application_Is_Manual_Review                        BOOLEAN
   
   -- Application Topic Completion
   ,Application_Is_Topic_Complete_Financial             BOOLEAN
   ,Application_Is_Topic_Complete_Housing_Hi            BOOLEAN
   ,Application_Is_Topic_Complete_IDV                   BOOLEAN
   ,Application_Is_Topic_Complete_Pet_Verifi            BOOLEAN
   ,Application_Is_Topic_Complete_Your_House            BOOLEAN
   ,Application_Topics_Progress                         VARCHAR(1000)
   
   -- Application Recommendations
   ,Application_Recommendation_Due_To_Crimin            VARCHAR(255)
   ,Application_Recommendation_Due_To_Evicti            VARCHAR(255)
   
   -- PMS Integration
   ,PMS_Application_URL                                 VARCHAR(1000)
   ,Findigs_Group_ID                                    VARCHAR(255)
   ,Findigs_Applicant_ID                                VARCHAR(255)        NOT NULL
   ,Unit_State                                          VARCHAR(100)
   
   -- Yardi Fields
   ,Yardi_Prospect_Code                                 VARCHAR(255)
   ,Yardi_Prospect_Hmy                                  NUMBER(18,0)
   ,Guest_Card_Status                                   VARCHAR(255)
   ,Is_Primary_Applicant                                BOOLEAN
   ,SSN                                                 VARCHAR(50)
   ,Date_of_Birth                                       DATE
   ,Employer_Name                                       VARCHAR(255)
   ,Job_Title                                           VARCHAR(255)
   ,Employer_Phone                                      VARCHAR(50)
   ,Salary_Amount                                        NUMBER(18,2)
   ,Emergency_Contact_Name                              VARCHAR(255)
   ,Emergency_Contact_Phone                             VARCHAR(50)

   -- Previous Prospect/Resident Tracking
   ,Previous_Prospect_Resident_Flag                     BOOLEAN
   ,Previous_Prospect_Resident_Status                   VARCHAR(255)
   ,Opportunity                                         VARCHAR(255)
   
   -- ETL Metadata
   ,etl_inserted_date                                   TIMESTAMP_NTZ(9)    NOT NULL
   ,etl_inserted_by                                     VARCHAR(100)        NOT NULL
   ,etl_task_key                                        NUMBER(38,0)        NOT NULL
   ,hash_diff_key                                       VARCHAR(40)         NOT NULL

   ,CONSTRAINT pk_link_contact_applicant PRIMARY KEY (Contact_Applicant_Key)
   ,CONSTRAINT ak_link_contact_applicant UNIQUE (Findigs_Applicant_ID)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS DV.LINK_CONTACT_APPLICANT;