/*CHANGE*/
CREATE OR REPLACE TABLE DV.SAT_PROPERTY_LEAD_DEAL_UPLOAD (
    TABLE_KEY                           VARCHAR(40) NOT NULL 
    ,PROPERTY_KEY                       VARCHAR(40) NOT NULL 
	,EFFECTIVE_TO_DATE                  TIMESTAMP_NTZ(9) NOT NULL
    ,FORMATTED_ADDRESS_ID               VARCHAR(255) NOT NULL 
    ,ORIGINAL_ADDRESS_ID                VARCHAR(255) NOT NULL 
    ,ADDRESS                            VARCHAR(255) NOT NULL 
	,CITY                               VARCHAR(255) NOT NULL
	,STATE_CODE                         VARCHAR(50) NOT NULL
	,ZIP                                VARCHAR(15) NOT NULL
	,BATHROOMS                          NUMBER(4,1)
	,BEDROOMS                           NUMBER(38,0)
    ,COMMUNITY_NAME                     VARCHAR(255)
    ,DEAL_SOURCE                        VARCHAR(255)
    ,DEAL_TYPE                          VARCHAR(255)
	,EXTERNAL_ID                        VARCHAR(255)
    ,FLOORPLAN_MODEL                    VARCHAR(255)
    ,HAS_BACKYARD_PATIO                 BOOLEAN
    ,HAS_BASEMENT_FINISHED              BOOLEAN
    ,HAS_BASEMENT_UNFINISHED            BOOLEAN
    ,HAS_CARPET                         BOOLEAN
    ,HAS_CEILING_FANS                   BOOLEAN
    ,HAS_FENCED_IN_YARD                 BOOLEAN
    ,HAS_FIREPLACE                      BOOLEAN
    ,HAS_GARBAGE_DISPOSAL               BOOLEAN
    ,HAS_GRANITE_COUNTERTOPS            BOOLEAN
    ,HAS_HARDWOOD_FLOORS                BOOLEAN
    ,HAS_HIGH_CEILINGS                  BOOLEAN
    ,HAS_LARGE_BACKYARD                 BOOLEAN
    ,HAS_MASTER_SUITE                   BOOLEAN
    ,HAS_OPEN_LAYOUT_FLOORPLAN          BOOLEAN
    ,HAS_SCREENED_IN_PORCH              BOOLEAN
    ,HAS_STAINLESS_STEEL_APPLIANCES     BOOLEAN
    ,HAS_STORM_SHELTER                  BOOLEAN 
    ,HAS_WALK_IN_CLOSETS                BOOLEAN
    ,HOA_FEE                            NUMERIC(38,0)
	,HOA_FREQUENCY                      VARCHAR(255)
    ,HOME_WARRANTY_EXPIRATION_DATE      VARCHAR(255)
    ,HOME_WARRANTY_TYPE                 VARCHAR(255)
    ,IBUYER_COMMENT                     VARCHAR(5000)
    ,LEAD_DATE                          TIMESTAMP_NTZ(9) 
	,LEASE_END_DATE                     DATE
	,LIST_PRICE                         NUMERIC(38,0)
    ,LOT_NUMBER                         VARCHAR(255)
    ,MSA                                VARCHAR(255)
	,OCCUPANCY_V_O                      VARCHAR(255)
	,OFFER                              NUMBER(38,0)
	,PIN                                VARCHAR(255)
	,PORTFOLIO_TAG                      VARCHAR(255)
	,PROPERTY_TYPE                      VARCHAR(255)
	,REJECT_REASON                      VARCHAR(5000)
	,RENT_MONTHLY_IN_PLACE              NUMERIC(38,0)
	,RESULT                             VARCHAR(255)
	,SOURCE_TYPE                        VARCHAR(255)
	,SQUARE_FOOTAGE                     NUMBER(38,0)
    ,YEAR_BUILT                         NUMBER(38,0)
    ,KL_SOURCE                          VARCHAR(50)
	,SOURCE_NAME                        VARCHAR(255)
	,HASH_DIFF_KEY                      VARCHAR(40) NOT NULL 
	,ETL_INSERTED_DATE                  TIMESTAMP_NTZ(9) NOT NULL
	,ETL_INSERTED_BY                    VARCHAR(100) NOT NULL
	,IS_CURRENT                         BOOLEAN NOT NULL
	,ETL_TASK_KEY                       NUMBER(38,0) NOT NULL
    ,CONSTRAINT PK_SAT_PROPERTY_LEAD_DEAL_UPLOAD  PRIMARY KEY(TABLE_KEY)
    ,CONSTRAINT UKP_SAT_PROPERTY_LEAD_DEAL_UPLOAD UNIQUE(PROPERTY_KEY, ORIGINAL_ADDRESS_ID, ETL_INSERTED_DATE)
    ,CONSTRAINT UKB_SAT_PROPERTY_LEAD_DEAL_UPLOAD UNIQUE(FORMATTED_ADDRESS_ID, ORIGINAL_ADDRESS_ID, ETL_INSERTED_DATE)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS DV.SAT_PROPERTY_LEAD_DEAL_UPLOAD
;