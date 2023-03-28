/*CHANGE*/
CREATE OR REPLACE TABLE dv.link_yardi_roommate (
   Email                           VARCHAR
   ,First_Name                     VARCHAR
   ,Last_Name                      VARCHAR
   ,Lessee                         VARCHAR
   ,Occupant_Type                  VARCHAR
   ,Phone_Number                   NUMBER(15,0)
   ,Relationship                   VARCHAR
   ,YardiProspect_ID               VARCHAR
   ,Yardi_Roommate_ID              VARCHAR
   ,etl_inserted_date      	     TIMESTAMP_NTZ(9) 	NOT NULL
   ,etl_inserted_by        	     VARCHAR(100) 		NOT NULL
   ,etl_task_key           	     NUMBER(38,0) 		NOT NULL
   ,hash_diff_key			            VARCHAR(40)			NOT NULL

   ,CONSTRAINT pk_link_yardi_roommate PRIMARY KEY (Yardi_Roommate_ID)
   ,CONSTRAINT ak_link_yardi_roommate UNIQUE (Email)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS dv.link_yardi_roommate;