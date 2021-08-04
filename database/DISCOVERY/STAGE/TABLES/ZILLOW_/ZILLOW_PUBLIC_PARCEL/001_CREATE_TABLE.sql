/*CHANGE*/
CREATE OR REPLACE TABLE STAGE.ZILLOW_PUBLIC_PARCEL (
    ADDRESS_FULL               	    VARCHAR(255) NOT NULL 
    ,ASSESSMENT_APN                 VARCHAR(255)
    ,BEDROOM_COUNT                  NUMERIC(4,0)
    ,BATH_FULL_COUNT                NUMERIC(4,0)
    ,BATH_1Q_COUNT                  NUMERIC(4,0)
    ,BATH_HALF_COUNT                NUMERIC(4,0)
    ,BATH_3Q_COUNT                  NUMERIC(4,0)
    ,BATH_TOTAL_COUNT               NUMERIC(4,1)
    ,BUILDING_COUNT                 NUMERIC(4,0)
	,BUILDING_SQUARE_FEET           NUMERIC(38,4)
	,CALCULATED_SQUARE_FEET         NUMERIC(38,4)
    ,COUNTY_NAME                    VARCHAR(255)
    ,GARAGE_CAR_COUNT               NUMERIC(2,1)
    ,GARAGE_TYPE                    VARCHAR(255)
    ,LAND_USE_DESC                  VARCHAR(255)
    ,LOT_SIZE_ACRES                 NUMERIC(38,4)
    ,LOT_SIZE_SQUARE_FEET           NUMERIC(38,4)
    ,OCCUPANCY_STATUS               VARCHAR(255)
    ,OWNER_NAMES                    VARCHAR(255)
    ,POOL_IND                       BOOLEAN
    ,PROPERTY_CONDITION             VARCHAR(255)
    ,PROPERTY_QUALITY               VARCHAR(255)
	,SEWER_TYPE                     VARCHAR(255) 
    ,WATER_TYPE                     VARCHAR(255)
	,YEAR_BUILT                     NUMERIC(4,0)
	,ETL_INSERTED_DATE              TIMESTAMP_NTZ(9) NOT NULL
	,ETL_INSERTED_BY                VARCHAR(100) NOT NULL
	,IS_CURRENT                     BOOLEAN NOT NULL
	,ETL_TASK_KEY                   NUMBER(38,0) NOT NULL
);

/*ROLLBACK*/
SELECT 1;