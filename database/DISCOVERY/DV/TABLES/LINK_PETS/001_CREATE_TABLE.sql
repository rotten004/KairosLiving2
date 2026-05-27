/*CHANGE*/
CREATE OR REPLACE TABLE DV.LINK_PETS (
    Pets_Applicant_Key                      VARCHAR(50)         NOT NULL
   ,Pet_HMY                                 NUMBER(18,0)        NOT NULL
   ,Pet_Type                                VARCHAR(255)
   ,Pet_Weight                              NUMBER(18,2)
   ,Pet_Age                                 NUMBER(3,0)
   ,Pet_Color                               VARCHAR(255)
   ,Pet_Name                                VARCHAR(255)
   ,Pet_Breed                               VARCHAR(255)
   ,Pet_Gender                              VARCHAR(255)
   ,Pet_Spayed_Neutered                     VARCHAR(255)
   ,Pet_Service_Animal                      VARCHAR(255)
   ,Opportunity_ID                          VARCHAR(50)
   ,Prospect_Code                           VARCHAR(50)

   -- ETL metadata
   ,etl_inserted_date                       TIMESTAMP_NTZ(9)    NOT NULL
   ,etl_inserted_by                         VARCHAR(100)        NOT NULL
   ,etl_task_key                            NUMBER(38,0)        NOT NULL
   ,hash_diff_key                           VARCHAR(40)         NOT NULL

   ,CONSTRAINT pk_lnk_pets PRIMARY KEY (Pets_Applicant_Key)
   ,CONSTRAINT ak_lnk_pets UNIQUE (Pet_HMY)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS DV.LINK_PETS;