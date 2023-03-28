/*CHANGE*/
CREATE OR REPLACE TABLE dv_stage.link_yardi_roommate (
    Email                           VARCHAR
    ,First_Name                     VARCHAR
    ,Last_Name                      VARCHAR
    ,Lessee                         VARCHAR
    ,Occupant_Type                  VARCHAR
    ,Phone_Number                   NUMBER(15,0)
    ,Relationship                   VARCHAR
    ,YardiProspect_ID               VARCHAR
    ,Yardi_Roommate_ID              VARCHAR
   -- End new fields
    ,etl_inserted_date              TIMESTAMP_NTZ(9)    NOT NULL 
    ,etl_inserted_by                VARCHAR             NOT NULL
    ,etl_task_key                   NUMBER(38,0)        NOT NULL
);

/*ROLLBACK*/
DROP TABLE IF EXISTS dv_stage.link_yardi_roommate;