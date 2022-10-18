/*CHANGE*/
CREATE OR REPLACE TABLE RAW_ONE_OFF.DEAL_UPLOAD (
	TABLE_KEY                           VARCHAR(40) NOT NULL 
    ,ADDRESS_FULL_ID                    VARCHAR(255) NOT NULL 
	,ADDRESS                            VARCHAR(255) NOT NULL
	,CITY                               VARCHAR(255) NOT NULL
	,STATE_CODE                         VARCHAR(50) NOT NULL
	,ZIP                                VARCHAR(15) NOT NULL
	,AGENT_COMPANY                      VARCHAR(255)
	,AGENT_EMAIL                        VARCHAR(255)
    ,AGENT_NAME                         VARCHAR(255)
	,AGENT_PHONE                        VARCHAR(50)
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
	,LEASE_END_DATE                     DATE
	,LIST_PRICE                         NUMERIC(38,0)
    ,LOT_NUMBER                         VARCHAR(255)
    ,MSA                                VARCHAR(255)
	,OCCUPANCY_V_O                      VARCHAR(255)
	,OFFER                              VARCHAR(50)
	,PIN                                VARCHAR(255)
	,PORTFOLIO_TAG                      VARCHAR(255)
	,PROPERTY_TYPE                      VARCHAR(255)
	,REJECT_REASON                      VARCHAR(5000)
	,RENT_MONTHLY_IN_PLACE              NUMERIC(38,0)
	,RESULT                             VARCHAR(255)
	,SOURCE_TYPE                        VARCHAR(255)
	,SQUARE_FOOTAGE                     NUMBER(38,0)
    ,YEAR_BUILT                         NUMBER(38,0)
	,ETL_INSERTED_DATE                  TIMESTAMP_NTZ(9) NOT NULL
	,ETL_INSERTED_BY                    VARCHAR(100) NOT NULL
	,IS_CURRENT                         BOOLEAN NOT NULL
	,ETL_TASK_KEY                       NUMBER(38,0) NOT NULL
	,HASH_DIFF_KEY                      VARCHAR(40)
    ,CONSTRAINT PK_DEAL_UPLOAD PRIMARY KEY(TABLE_KEY)
    ,CONSTRAINT UK_DEAL_UPLOAD UNIQUE(ADDRESS_FULL_ID, ETL_INSERTED_DATE)
);

/*ROLLBACK*/
SELECT 1;