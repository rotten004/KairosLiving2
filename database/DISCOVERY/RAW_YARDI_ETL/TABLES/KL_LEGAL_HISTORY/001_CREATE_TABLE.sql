/*CHANGE*/

DROP TABLE IF EXISTS RAW_YARDI_ETL.KL_LEGAL_HISTORY;

CREATE OR REPLACE TABLE RAW_YARDI_ETL.KL_LEGAL_HISTORY (   

     hLegalAction NUMBER(18,0) NULL 
    ,hTenant NUMBER(18,0) NULL 
    ,Resident_ID char(8) NULL 
    ,Legal_Book NUMBER(18,0) NULL 
    ,Card_Type varchar(25) NULL 
    ,Card_Reason varchar(25) NULL 
    ,Card_Status varchar(25) NULL 
    ,Card_Alert varchar(25) NULL 
    ,Card_Begin_Date datetime NULL 
    ,Card_Closed_Date datetime NULL 
    ,Card_Notes nvarchar(3000) NULL 
    ,Account varchar(200) NULL 
    ,L_and_T varchar(200) NULL 
    ,Attorney varchar(200) NULL 
    ,Court varchar(200) NULL 
    ,Card_Created_Date datetime NULL 
    ,Action_Type varchar(25) NULL 
    ,Action_Event varchar(25) NULL 
    ,Action_Begin_Date datetime NULL 
    ,Action_Due_Date datetime NULL 
    ,Misc_Flags varchar(20) NULL 
    ,Action_Amount NUMBER(18,2) NULL 
    ,Action_Status varchar(6) NULL 
    ,Action_Attorney_Fee NUMBER(18,2) NULL 
    ,Action_Notes nvarchar(3000) NULL 
    ,Charge_ID NUMBER(18,0) NULL  
    ,ETL_INSERTED_BY VARCHAR NULL DEFAULT CURRENT_USER() 
    ,ETL_INSERTED_DTM TIMESTAMP_NTZ NULL DEFAULT CURRENT_TIMESTAMP() );  

/*ROLLBACK*/

DROP TABLE IF EXISTS RAW_YARDI_ETL.KL_LEGAL_HISTORY;