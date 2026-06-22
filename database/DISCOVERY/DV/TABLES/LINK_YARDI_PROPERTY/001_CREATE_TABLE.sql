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
   ,Rently_Property_Status      VARCHAR
   ,Tenant_Status               VARCHAR
   ,Listed_Rental_Price         NUMBER(5,0)
   ,Amenity_Fee                 NUMBER(5,0)
   ,Cross_Sell_Available        NUMBER(5,0)
   ,Concession_Description      VARCHAR
   ,Concession_Amount           NUMBER(5,0)
   ,Concession_Start_Date       DATE
   ,Concession_End_Date         DATE
   ,Application_Link            VARCHAR
   ,Marketing_Strategy          VARCHAR
   ,Listing_Agent               VARCHAR
   ,Findigs_Application_Link    VARCHAR
   ,Property_Sale_Date          DATE
   ,Homes                       VARCHAR(50)
   ,Community_Deal_Name         VARCHAR
   ,Fenced_In_Yard              BOOLEAN
   ,Floorplan_Model             VARCHAR(255)
   ,HOA_Required                BOOLEAN
   ,Major_Pest_Issues           BOOLEAN
   ,Active_Groups_Count         NUMBER(38,0)
   ,Installed_Device_Smart_Lock VARCHAR
   ,Leasing_Requirements        VARCHAR
   ,On_Hold                     BOOLEAN
   ,Hold_Reasons                VARCHAR
   -- Begin New Fields
   ,Leasing_Cycle_Start_Date    DATE
   ,Construction_Certified_Date DATE
   ,Marketing_Certified_Date    DATE
   ,Last_Rent_Change_Date       DATE
   ,Is_Occupied_Waitlist        BOOLEAN
   ,Is_Vacant_Waitlist          BOOLEAN
   -- End New Fields 
   ,etl_inserted_date      	    TIMESTAMP_NTZ(9) 	NOT NULL
   ,etl_inserted_by        	    VARCHAR(100) 		NOT NULL
   ,etl_task_key           	    NUMBER(38,0) 		NOT NULL
   ,hash_diff_key			    VARCHAR(40)			NOT NULL

   ,CONSTRAINT pk_link_yardi_property PRIMARY KEY (Yardi_Property_Key)
   ,CONSTRAINT ak_link_yardi_property UNIQUE (Formatted_Address_ID)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS dv.link_yardi_property;