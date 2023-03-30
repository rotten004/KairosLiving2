/*CHANGE*/
CREATE OR REPLACE TABLE dv.link_yardi_property (
    Yardi_Property_Key          VARCHAR(50)         NOT NULL
   ,Formatted_Address_ID        VARCHAR(255)        NOT NULL 
   ,Acquisition_Date            DATE
   ,Active_Leads                NUMBER(38,0)
   ,Active_Yardi_Guest_Cards    NUMBER(38,0)
   ,Address                     VARCHAR(255)
   ,Bathrooms                   NUMBER(4,1)    
   ,Bedrooms                    NUMBER(4,0) 
   ,City                        VARCHAR 
   ,Market_MSA                  VARCHAR
   ,Square_feet                 NUMBER(38,0)
   ,State                       VARCHAR
   ,Type                        VARCHAR
   ,Yardi_Master_Status         VARCHAR
   ,Yardi_Property_Code         VARCHAR
   ,Yardi_Property_Status       VARCHAR
   ,Yardi_Property_URL          VARCHAR
   ,Zip                         VARCHAR
   ,Days_On_Market              NUMBER(38,0)
   ,Rent_Ready_Date             DATE
   ,Rently_ID                   NUMBER(38,0)
   ,Rently_Marketing_Link       VARCHAR
   ,Latitude                    NUMBER(16,10)
   ,Longitude                   NUMBER(16,10)
   ,Rehab_Complete              DATE
   ,Rehab_Budget                NUMBER(38,0)
   ,HOA_Restrictions            VARCHAR
   ,Listed_Rental_Price__c      NUMBER(38,0)
   ,etl_inserted_date      	    TIMESTAMP_NTZ(9) 	NOT NULL
   ,etl_inserted_by        	    VARCHAR(100) 		NOT NULL
   ,etl_task_key           	    NUMBER(38,0) 		NOT NULL
   ,hash_diff_key			    VARCHAR(40)			NOT NULL

   ,CONSTRAINT pk_link_yardi_property PRIMARY KEY (Yardi_Property_Key)
   ,CONSTRAINT ak_link_yardi_property UNIQUE (Formatted_Address_ID)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS dv.link_yardi_property;