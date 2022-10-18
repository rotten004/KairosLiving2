/*CHANGE*/
CREATE OR REPLACE TABLE DV.SAT_BUYER_MODEL (
  TABLE_KEY                                             VARCHAR(40)         NOT NULL
    ,BUYER_KEY                                          VARCHAR(40)         NOT NULL
    ,EFFECTIVE_FROM_DATE                                TIMESTAMP_NTZ(9)    NOT NULL
    ,EFFECTIVE_TO_DATE                                  TIMESTAMP_NTZ(9)    NOT NULL
    ,BUYER_ID                                           VARCHAR(255)        NOT NULL
    ,TYPE                                               VARCHAR(50)
    ,AMORTIZATION_MONTHS                                NUMBER(38,0)  
    ,ANNUAL_VACANT_UTILITIES_AMT                        NUMBER(38,0)
    ,AUCTION_COSTS_AMT                                  NUMBER(38,0)
    ,BAD_DEBT_PCT	                                      NUMBER(6,5)
    ,BD_RESERVE_IND	                                    BOOLEAN
    ,CAPEX_AMT	                                        NUMBER(38,0)
    ,CLOSING_COSTS_AMT                                  NUMBER(38,0)
    ,DAYS_ON_MARKET                                     NUMBER(38,0)
    ,DILIGENCE_COSTS_AMT                                NUMBER(38,0)
    ,EQUITY_PARTNER_PROMOTE_INITIAL_PCT                 NUMBER(6,5)
    ,EQUITY_PARTNER_PROMOTE_SECOND_PCT                  NUMBER(6,5)
    ,EQUITY_PARTNER_PROMOTE_THIRD_PCT                   NUMBER(6,5)
    ,EXIT_CAP_PCT	                                      NUMBER(6,5)
    ,EXIT_COSTS_PCT	                                    NUMBER(6,5)
    ,EXPENSE_GROWTH_PCT	                                NUMBER(6,5)
    ,HC_Z_RENT_BASIS_PCT	                              NUMBER(6,5)
    ,HOLD_TERM	                                        VARCHAR(255)
    ,I_O_PERIOD_MONTHS                                  NUMBER(38,0) 
    ,INITIAL_VACANCY_TERM	                              VARCHAR(255)
    ,INTEREST_EXPENSE_PCT	                              NUMBER(6,5)
    ,INTEREST_RATE_SPREAD_PCT	                          NUMBER(6,5)
    ,KAIROS_PROMOTE_INITIAL_PCT	                        NUMBER(6,5)
    ,KAIROS_PROMOTE_SECOND_PCT	                        NUMBER(6,5)
    ,KAIROS_PROMOTE_THIRD_PCT                           NUMBER(6,5)
    ,LEASING_FEE_FLAT_AMT                               NUMBER(38,0)
    ,LEASING_FEE_PCT	                                  NUMBER(6,5)
    ,LEGAL_COSTS_AMT                                    NUMBER(38,0)
    ,LOAN_COSTS_AMT                                     NUMBER(38,0)
    ,LOAN_FEE_PCT	                                      NUMBER(6,5)
    ,LTV_PCT	                                          NUMBER(6,5)
    ,MARKETING_AND_TECH_AMT	                            NUMBER(38,0)
    ,MAX_OFFER_TO_LIST_PCT	                            NUMBER(6,5)
    ,OTHER_COSTS_FLAT_AMT                               NUMBER(38,0)
    ,OTHER_COSTS_PCT                                    NUMBER(6,5)
    ,PAYMENT_AFTER_PREFERRED_INITIAL_PCT                NUMBER(6,5)
    ,PAYMENT_AFTER_PREFERRED_SECOND_PCT                 NUMBER(6,5)
    ,PAYMENT_AFTER_PREFERRED_THIRD_PCT                  NUMBER(6,5)
    ,PREFERRED_RETURN_HANDLE_INITIAL_PCT                NUMBER(6,5)
    ,PREFERRED_RETURN_HANDLE_SECOND_PCT                 NUMBER(6,5)
    ,PREFERRED_RETURN_HANDLE_THIRD_PCT                  NUMBER(6,5)
    ,PROJECTED_HPA_PCT                                  NUMBER(6,5)
    ,PROPERTY_MANAGEMENT_FEE_PCT                        NUMBER(6,5)
    ,PROPERTY_TAX_GROWTH_PCT                            NUMBER(6,5)
    ,REHAB_FEE_PCT                                      NUMBER(6,5)
    ,RENT_GROWTH_PCT                                    NUMBER(6,5)
    ,REPAIRS_AND_MAINTENANCE_AMT                        NUMBER(38,0)
    ,REPAIRS_AND_MAINTENANCE_NEW_CONSTRUCTION_AMT       NUMBER(38,0)
    ,REQUIRED_ANNUAL_FLIP_RETURN_PCT                    NUMBER(6,5)
    ,REQUIRED_CAP_RATE_PCT                              NUMBER(6,5)
    ,REQUIRED_DISCOUNT_PCT                              NUMBER(6,5)
    ,REQUIRED_FLIP_PROFIT_AMT                           NUMBER(38,0)
    ,SECURITIZATION_INITIAL_LOAN_DATE                   DATE
    ,SECURITIZATION_INTEREST_RATE_PCT                   NUMBER(6,5)
    ,SECURITIZATION_LOAN_FEES_PCT                       NUMBER(6,5)
    ,SECURITZATION_LTV_PCT                              NUMBER(6,5)
    ,SOURCING_FEE_AMT                                   NUMBER(38,0)
    ,STABILIZED_LTV_BASIS_PCT                           NUMBER(6,5)
    ,TURN_AMT	                                          NUMBER(38,0)
    ,VACANCY_LOSS_PCT	                                  NUMBER(6,5)
    ,ZILLOW_PREMIUM_PCT	                                NUMBER(6,5)
    ,IS_ACTIVE                                          BOOLEAN 
    ,ETL_INSERTED_DATE                                  TIMESTAMP_NTZ(9)    NOT NULL
    ,ETL_INSERTED_BY                                    VARCHAR(100)        NOT NULL
    ,IS_CURRENT                                         BOOLEAN             NOT NULL
    ,HASH_DIFF_KEY                                      VARCHAR(40)         NOT NULL
    ,ETL_TASK_KEY                                       NUMBER              NOT NULL  
  
    ,CONSTRAINT pk_sat_buyer_model PRIMARY KEY (table_key)
    ,CONSTRAINT ak_sat_buyer_model UNIQUE (buyer_id, effective_from_date)
);


/*ROLLBACK*/
DROP TABLE IF EXISTS dv.sat_buyer_model;