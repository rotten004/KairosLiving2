/*CHANGE*/
CREATE OR REPLACE TABLE ADMIN.BUYER_FILTER_CRITERIA (
	TABLE_KEY           	VARCHAR(40) NOT NULL 
    ,Buyer                  VARCHAR(255) NOT NULL 
    ,AMI_Min                NUMBER(38,0)
    ,AMI_Max                NUMBER(38,0)
    ,Avg_AVM_Min            NUMBER(38,0)
    ,Avg_AVM_Max            NUMBER(38,0)
    ,Avg_AVM_Rent_Min       NUMBER(38,0)
    ,Avg_AVM_Rent_Max       NUMBER(38,0)
    ,Baths_Min              NUMBER(4,1)
    ,Baths_Max              NUMBER(4,1)
    ,Beds_Min               NUMBER(4,0)
    ,Beds_Max               NUMBER(4,0)
    ,Exclude_Cabin          BOOLEAN
    ,Exclude_Pool           BOOLEAN
    ,Garage_Spots_Min       NUMBER(8,0)
    ,Garage_Spots_Max       NUMBER(8,0)
    ,HC_Rent_Min            NUMBER(38,0)
    ,HC_Rent_Max            NUMBER(38,0)
    ,HC_Val_Min             NUMBER(38,0)
    ,HC_Val_Max             NUMBER(38,0)
    ,Lot_Size_Min           NUMBER(38,0)
    ,Lot_Size_Max           NUMBER(38,0)
    ,Max_Bid_Min            NUMBER(38,0)
    ,Max_Bid_Max            NUMBER(38,0)
    ,Purchase_Price_Min     NUMBER(38,0)
    ,Purchase_Price_Max     NUMBER(38,0)
    ,Sq_Ft_Min              NUMBER(38,0)
    ,Sq_Ft_Max              NUMBER(38,0)
    ,Yr_Built_Min           NUMBER(4,0)
    ,Yr_Built_Max           NUMBER(4,0)
    ,Z_Rent_Min             NUMBER(38,0)
    ,Z_Rent_Max             NUMBER(38,0)
    ,Zestimate_Min          NUMBER(38,0)
    ,Zestimate_Max          NUMBER(38,0)
	,ETL_INSERTED_DATE  	TIMESTAMP_NTZ(9) NOT NULL
	,ETL_INSERTED_BY    	VARCHAR(100) NOT NULL
	,IS_CURRENT         	BOOLEAN NOT NULL
	,ETL_TASK_KEY       	NUMBER(38,0) NOT NULL
	,HASH_DIFF_KEY      	VARCHAR(40)
    ,CONSTRAINT PK_BUYER_FILTER_CRITERIA PRIMARY KEY(TABLE_KEY) 
    ,CONSTRAINT UK_BUYER_FILTER_CRITERIA UNIQUE(BUYER, ETL_INSERTED_DATE)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS ADMIN.BUYER_FILTER_CRITERIA
;