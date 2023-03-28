/*CHANGE*/
CREATE OR REPLACE TABLE dv.link_yardi_prospects (
    Yardi_Prospects_Key             VARCHAR(40)         NOT NULL 
   ,Email                           VARCHAR             NOT NULL 
   ,Yardi_Prospect_Code             VARCHAR
   ,Is_Primary_Applicant            BOOLEAN
   ,Cell_Phone                      NUMBER(15,0)
   ,Home_Phone                      NUMBER(15,0)
   ,Other_Phone                     NUMBER(15,0)
   ,Guest_Card_Status               VARCHAR
   ,Selected_Property_Address       VARCHAR
   ,Selected_Property_Code          VARCHAR
   ,Application_Date                DATE
   ,Approval_Date                   DATE
   ,Denied_Date                     DATE
   ,Canceled_Date                   DATE
   ,Last_Yardi_Contact_Note         VARCHAR
   ,Yardi_Property                  VARCHAR(40)
   ,Yardi_Prospect_URL              VARCHAR
   -- New fields below
   ,Yardi_Resident_Code             VARCHAR
   ,First_Name                      VARCHAR
   ,Last_Name                       VARCHAR
   ,Balance                         NUMBER(6,0)
   ,NSF_Count                       NUMBER(6,0)
   ,Late_Pay_Count                  NUMBER(6,0)
   ,Collections_Memo_Date           DATE
   ,Collections_Memo                VARCHAR
   ,Renewals_Memo_Date              DATE
   ,Renewals_Memo                   VARCHAR
   ,Current_Base_Rent               NUMBER(6,0)
   ,Market_Rent                     NUMBER(6,0)
   ,Target_Rent                     NUMBER(6,0)
   ,Current_Amenity_Fees            NUMBER(6,0)
   ,Current_Pet_Rent                NUMBER(6,0)
   ,Current_MTM_Rent                NUMBER(6,0)
   ,Current_Short_Term_Lease_Fee    NUMBER(6,0)
   ,Current_Other_Charges           NUMBER(6,0)
   ,Total_Current_Charges           NUMBER(6,0)
   ,Resident_Status                 VARCHAR
   ,Proposal_Created_Date           DATE
   ,Market_Subsidy                  VARCHAR
   ,Inherited_Organic               VARCHAR
   ,Proposal_Status                 VARCHAR
   ,Current_Lease_Start_Date        DATE
   ,Current_Lease_End_Date          DATE
   ,Yardi_Resident_Link             VARCHAR
   ,Signatures_Needed               VARCHAR
   ,Ready_For_Counter_Signature     BOOLEAN
   ,Type__c                         VARCHAR
   -- End new fields
   ,etl_inserted_date               TIMESTAMP_NTZ(9)    NOT NULL 
   ,etl_inserted_by                 VARCHAR             NOT NULL
   ,etl_task_key                    NUMBER(38,0)        NOT NULL
   ,hash_diff_key			    VARCHAR(40)			NOT NULL

	,CONSTRAINT pk_link_yardi_prospects PRIMARY KEY (Yardi_Prospects_Key)
	,CONSTRAINT ak_link_yardi_prospects UNIQUE (Email)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS dv.link_yardi_prospects;