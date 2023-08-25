/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.KL_WORKORDERS;

CREATE OR REPLACE TABLE raw_yardi_etl.KL_WORKORDERS
(
            hWO				NUMBER(18,0)
           ,hProperty				NUMBER(18,0)
           ,hTenant				NUMBER(18,0)
           ,hVendor				NUMBER(18,0)
           ,Vendor				VARCHAR(256)
           ,Origin				VARCHAR(29)
           ,KL_Team				VARCHAR(200)
           ,Category				VARCHAR(30)
           ,Subcategory				VARCHAR(30)
           ,Yardi_Status				VARCHAR(200)
           ,Status				VARCHAR(200)
           ,Status_Class				VARCHAR(200)
           ,Yardi_Priority				VARCHAR(30)
           ,Priority				VARCHAR(200)
           ,Priority_Class				VARCHAR(200)
           ,Brief_Description				VARCHAR(35)
           ,Full_Description				VARCHAR(1500)
           ,Access_Notes				VARCHAR(1500)
           ,Tech_Notes				VARCHAR(1500)
           ,Vendor_Notes				VARCHAR(4000)
           ,Call_Date				TIMESTAMP_NTZ(9)
           ,Scheduled_Date				TIMESTAMP_NTZ(9)
           ,In_Progress_Date				TIMESTAMP_NTZ(9)
           ,Canceled_Date				TIMESTAMP_NTZ(9)
           ,Work_Completed_Date				TIMESTAMP_NTZ(9)
           ,Closed_Date				TIMESTAMP_NTZ(9)
           ,Tenant_Responsible				VARCHAR(3)
           ,Reason				VARCHAR(100)
           ,Relocation				VARCHAR(30)
           ,Insurance				VARCHAR(30)
           ,Initial_Bid_Amount				VARCHAR(30)
           ,Final_Bid_Amount				VARCHAR(30)
           ,Change_Orders_Amount				VARCHAR(30)
           ,Charge_Back_Amount				VARCHAR(30)
           ,Total_Pay				NUMBER(21,2)
           ,Invoice_Amount				NUMBER(21,2)
           ,Invoice_No				VARCHAR(50)
           ,Related_WO				NUMBER(18,0)
           ,WO_Link				VARCHAR(97)
           ,etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER
           ,etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_KL_WORKORDERS PRIMARY KEY (hWO)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.KL_WORKORDERS;