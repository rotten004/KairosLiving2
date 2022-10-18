/*CHANGE*/
CREATE OR REPLACE TABLE dv.sat_buyer_filters (
  table_key                     VARCHAR(40)         NOT NULL
    ,buyer_key                  VARCHAR(40)         NOT NULL
    ,effective_from_date        TIMESTAMP_NTZ(9)    NOT NULL
    ,effective_to_date          TIMESTAMP_NTZ(9)    NOT NULL
    ,buyer_id                   VARCHAR             NOT NULL
    ,AMI_Min                    NUMBER(38,0)
    ,AMI_Max                    NUMBER(38,0)
    ,Avg_AVM_Min                NUMBER(38,0)
    ,Avg_AVM_Max                NUMBER(38,0)
    ,Avg_AVM_Rent_Min           NUMBER(38,0)
    ,Avg_AVM_Rent_Max           NUMBER(38,0)
    ,Baths_Min                  NUMBER(4,1)
    ,Baths_Max                  NUMBER(4,1)
    ,Beds_Min                   NUMBER(4,0)
    ,Beds_Max                   NUMBER(4,0)
    ,Crime_Score_Max            NUMBER(38,0)
    ,Exclude_Cabin              BOOLEAN
    ,Exclude_Code_Violations    BOOLEAN
    ,Exclude_Condo              BOOLEAN
    ,Exclude_Duplex             BOOLEAN
    ,Exclude_Fire_Damage        BOOLEAN
    ,Exclude_Flood_Zone         BOOLEAN
    ,Exclude_Freeway            BOOLEAN
    ,Exclude_Gated              BOOLEAN
    ,Exclude_HOA_Rent_Restrict  BOOLEAN
    ,Exclude_Industrial         BOOLEAN
    ,Exclude_Manufactured       BOOLEAN
    ,Exclude_Pool               BOOLEAN
    ,Exclude_Senior_Housing     BOOLEAN
    ,Exclude_Septic             BOOLEAN
    ,Exclude_Solar              BOOLEAN
    ,Exclude_Townhome           BOOLEAN
    ,Exclude_Train              BOOLEAN
    ,Exclude_Well               BOOLEAN
    ,Garage_Spots_Min           NUMBER(8,0)
    ,Garage_Spots_Max           NUMBER(8,0)
    ,HC_Rent_Min                NUMBER(38,0)
    ,HC_Rent_Max                NUMBER(38,0)
    ,HC_Val_Min                 NUMBER(38,0)
    ,HC_Val_Max                 NUMBER(38,0)
    ,HPA_Min                    NUMBER(38,0)
    ,HPA_Max                    NUMBER(38,0)
    ,Lot_Size_Min               NUMBER(38,0)
    ,Lot_Size_Max               NUMBER(38,0)
    ,Max_Bid_Min                NUMBER(38,0)
    ,Max_Bid_Max                NUMBER(38,0)
    ,Purchase_Price_Min         NUMBER(38,0)
    ,Purchase_Price_Max         NUMBER(38,0)
    ,School_Score_Min           NUMBER(38,0)
    ,Sq_Ft_Min                  NUMBER(38,0)
    ,Sq_Ft_Max                  NUMBER(38,0)
    ,Yr_Built_Min               NUMBER(4,0)
    ,Yr_Built_Max               NUMBER(4,0)
    ,Z_Rent_Min                 NUMBER(38,0)
    ,Z_Rent_Max                 NUMBER(38,0)
    ,Zestimate_Min              NUMBER(38,0)
    ,Zestimate_Max              NUMBER(38,0)
    ,IS_ACTIVE                  BOOLEAN 
    ,etl_inserted_date          TIMESTAMP_NTZ(9)    NOT NULL
    ,etl_inserted_by            VARCHAR(100)        NOT NULL
    ,is_current                 BOOLEAN             NOT NULL
    ,hash_diff_key              VARCHAR(40)         NOT NULL
    ,etl_task_key               NUMBER              NOT NULL
  
  ,CONSTRAINT pk_sat_buyer_filters PRIMARY KEY (table_key)
  ,CONSTRAINT ak_sat_buyer_filters UNIQUE (buyer_id, effective_from_date)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS dv.sat_buyer_filters;