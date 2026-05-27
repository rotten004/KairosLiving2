/*CHANGE*/
CREATE OR REPLACE TABLE DV.LINK_OCCUPANTS (
    Occupant_Key                            VARCHAR(50)         NOT NULL
   ,Occupant_HMY                            NUMBER(18,0)        NOT NULL
   ,First_Name                              VARCHAR(255)
   ,Last_Name                               VARCHAR(255)
   ,Relationship                            VARCHAR(255)
   ,Occupant_Type                           VARCHAR(50)
   ,Date_of_Birth                           DATE
   ,Cell_Phone                              VARCHAR(50)
   ,Email                                   VARCHAR(255)
   ,Lessee                                  NUMBER(18,0)
   ,Primary_Prospect_Code                   VARCHAR(50)
   ,Primary_Prospect_HMY                    NUMBER(18,0)
   ,Opportunity_ID                          VARCHAR(50)
   ,Findigs_Group_ID                        VARCHAR(50)

   -- ETL metadata
   ,etl_inserted_date                       TIMESTAMP_NTZ(9)    NOT NULL
   ,etl_inserted_by                         VARCHAR(100)        NOT NULL
   ,etl_task_key                            NUMBER(38,0)        NOT NULL
   ,hash_diff_key                           VARCHAR(40)         NOT NULL

   ,CONSTRAINT pk_lnk_occupants PRIMARY KEY (Occupant_Key)
   ,CONSTRAINT ak_lnk_occupants UNIQUE (Occupant_HMY)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS DV.LINK_OCCUPANTS;
