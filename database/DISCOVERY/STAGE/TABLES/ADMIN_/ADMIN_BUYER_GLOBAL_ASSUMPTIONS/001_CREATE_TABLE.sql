/*CHANGE*/
CREATE OR REPLACE TABLE STAGE.ADMIN_BUYER_GLOBAL_ASSUMPTIONS (
    BUYER	                        VARCHAR(255)
    ,TYPE	                        VARCHAR(50)
    ,ANNUAL_VACANT_UTILITIES_AMT    NUMBER(38,0)
    ,BAD_DEBT_PCT	                NUMBER(6,5)
    ,BD_RESERVE_IND	                BOOLEAN
    ,CAPEX_AMT	                    NUMBER(38,0)
    ,EXIT_CAP_PCT	                NUMBER(6,5)
    ,EXIT_COSTS_PCT	                NUMBER(6,5)
    ,EXPENSE_GROWTH_PCT	            NUMBER(6,5)
    ,HC_Z_RENT_BASIS_PCT	        NUMBER(6,5)
    ,HOLD_TERM	                    VARCHAR(255)
    ,INITIAL_VAC_TERM	            VARCHAR(255)
    ,INTEREST_EXPENSE_PCT	        NUMBER(6,5)
    ,INTEREST_RATE_SPREAD_PCT	    NUMBER(6,5)
    ,LEASE_FEE_PCT	                NUMBER(6,5)
    ,LTV_PCT	                    NUMBER(6,5)
    ,M_AND_T_AMT	                NUMBER(38,0)
    ,MAX_OFFER_TO_LIST_PCT	        NUMBER(6,5)
    ,PROJECTED_HPA_PCT	            NUMBER(6,5)
    ,PROP_MGMT_PCT	                NUMBER(6,5)
    ,R_AND_M_AMT	                NUMBER(38,0)
    ,REHAB_FEE_PCT	                NUMBER(6,5)
    ,RENT_GROWTH_PCT	            NUMBER(6,5)
    ,REQ_CAP_RATE_PCT	            NUMBER(6,5)
    ,REQ_DISCOUNT_PCT	            NUMBER(6,5)
    ,REQD_ANN_FLIP_RETURN_PCT	    NUMBER(6,5)
    ,REQD_FLIP_PROFIT_AMT	        NUMBER(38,0)
    ,TURN_AMT	                    NUMBER(38,0)
    ,VACANCY_PCT	                NUMBER(6,5)
    ,ZILLOW_PREMIUM_PCT	            NUMBER(6,5)
	,ETL_INSERTED_DATE              TIMESTAMP_NTZ(9) NOT NULL
	,ETL_INSERTED_BY                VARCHAR(100) NOT NULL
	,IS_CURRENT                     BOOLEAN NOT NULL
	,ETL_TASK_KEY                   NUMBER(38,0) NOT NULL
);

/*ROLLBACK*/
DROP TABLE IF EXISTS STAGE.ADMIN_BUYER_GLOBAL_ASSUMPTIONS;