/*CHANGE*/
CREATE OR REPLACE TABLE dv.link_yardi_prospects (
    Yardi_Prospects_Key                 VARCHAR(40)         NOT NULL 
   ,Email                               VARCHAR             NOT NULL 
   ,Yardi_Prospect_Code                 VARCHAR
   ,Is_Primary_Applicant                BOOLEAN
   ,Cell_Phone                          NUMBER(15,0)
   ,Home_Phone                          NUMBER(15,0)
   ,Other_Phone                         NUMBER(15,0)
   ,Guest_Card_Status                   VARCHAR
   ,Selected_Property_Address           VARCHAR
   ,Selected_Property_Code              VARCHAR
   ,Application_Date                    DATE
   ,Approval_Date                       DATE
   ,Denied_Date                         DATE
   ,Canceled_Date                       DATE
   ,Prospect_Name                       VARCHAR
   ,Last_Yardi_Contact_Note             VARCHAR
   ,Yardi_Property                      VARCHAR(40)
   ,Yardi_Prospect_URL                  VARCHAR
    -- Begin New Fields
   ,Findigs_Application_Link            VARCHAR
   ,Findigs_Applicant_Phone_Number      VARCHAR
   ,Findigs_Applicant_Email             VARCHAR
   ,Findigs_Applicant_Status            VARCHAR
   ,Findigs_Group_Status                VARCHAR
   ,Findigs_Group_Submitted_At          TIMESTAMP_NTZ(9)
   ,Findigs_Group_Workflow_Status       VARCHAR
   ,Findigs_Group_Workflow_Status_At    TIMESTAMP_NTZ(9)
   ,Findigs_Group_Review_URL            VARCHAR
   ,Findigs_Group_Comments              VARCHAR
    -- End New Fields
   ,etl_inserted_date                   TIMESTAMP_NTZ(9)    NOT NULL 
   ,etl_inserted_by                     VARCHAR             NOT NULL
   ,etl_task_key                        NUMBER(38,0)        NOT NULL
   ,hash_diff_key			            VARCHAR(40)			NOT NULL

	,CONSTRAINT pk_link_yardi_prospects PRIMARY KEY (Yardi_Prospects_Key)
	,CONSTRAINT ak_link_yardi_prospects UNIQUE (Email)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS dv.link_yardi_prospects;