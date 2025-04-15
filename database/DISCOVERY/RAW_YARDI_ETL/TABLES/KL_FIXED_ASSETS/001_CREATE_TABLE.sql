/*CHANGE*/

DROP TABLE IF EXISTS RAW_YARDI_ETL.KL_FIXED_ASSETS;

CREATE OR REPLACE TABLE RAW_YARDI_ETL.KL_FIXED_ASSETS (   

    Asset_Code                    VARCHAR
      ,Asset_Name                 VARCHAR  
      ,Asset_Type_Code            VARCHAR      
      ,Asset_Type                 VARCHAR  
      ,Asset_Group_Code           VARCHAR  
      ,Asset_Group                VARCHAR  
      ,Yardi_ID                   VARCHAR  
      ,Address                    VARCHAR  
      ,Acquisition_Date           DATETIME  
      ,Supply_Vendor_ID           VARCHAR  
      ,Supply_Vendor_Name         VARCHAR  
      ,Depreciation_Group_Code    VARCHAR  
      ,Depreciation_Group         VARCHAR  
      ,Depreciation_Method        VARCHAR  
      ,Purchase_Date              DATETIME
      ,Purchase_Price             NUMBER (18,4)
      ,Intercompany_DNU           VARCHAR  
      ,Resident                   VARCHAR  
      ,Intercompany               VARCHAR  
      ,Cost_Center                VARCHAR  
      ,Dev_Deal                   VARCHAR  
      ,IM_Property                VARCHAR  
      ,State                      VARCHAR  

      ,Asset_Serial_Number        VARCHAR    
      ,Asset_Notes                VARCHAR
      ,Asset_Initial_Post_Month   VARCHAR
            
      ,ETL_INSERTED_BY VARCHAR  DEFAULT CURRENT_USER() 
      ,ETL_INSERTED_DTM TIMESTAMP_NTZ  DEFAULT CURRENT_TIMESTAMP() );  



/*ROLLBACK*/

DROP TABLE IF EXISTS RAW_YARDI_ETL.KL_FIXED_ASSETS;