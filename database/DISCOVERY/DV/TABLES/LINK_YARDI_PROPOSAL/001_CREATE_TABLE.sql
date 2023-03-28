/*CHANGE*/
CREATE OR REPLACE TABLE dv.link_yardi_proposal (
    Addt_Monthly_Charges            NUMBER(6,0)
    ,Concession                     NUMBER(6,0)
    ,Effective_Date                 TIMESTAMP_NTZ(9)
    ,End_Date                       TIMESTAMP_NTZ(9)
    ,Lease_Term_Months              NUMBER(6,0)
    ,Monthly_Amenity_Fee            NUMBER(6,0)
    ,Monthly_Rent                   NUMBER(6,0)
    ,Start_Date                     TIMESTAMP_NTZ(9)
    ,Status                         VARCHAR
    ,Updated_Date                   TIMESTAMP_NTZ(9)
    ,YardiProspect_ID               NUMBER(6,0)
    ,Yardi_Link                     NUMBER(6,0)
    ,etl_inserted_date              TIMESTAMP_NTZ(9)    NOT NULL 
    ,etl_inserted_by                VARCHAR             NOT NULL
    ,etl_task_key                   NUMBER(38,0)        NOT NULL
    ,hash_diff_key                  VARCHAR(40)         NOT NULL

    ,CONSTRAINT pk_link_yardi_proposal PRIMARY KEY (Yardi_Link)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS dv.link_yardi_proposal;