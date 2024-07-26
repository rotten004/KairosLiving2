/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_kl_account_map;

CREATE OR REPLACE TABLE raw_yardi_etl.kl_account_map
(
    hacctmap                                NUMERIC(18,0),
    hacct                                   VARCHAR(200),
    account_id                              VARCHAR(200),
    account                                 VARCHAR(200),
    balance                                 NUMBER (10,0),
    exclude                                 NUMBER (10,0),
    budget                                  NUMBER (10,0),
    budget_subcategory                      VARCHAR(200),
    budget_category                         VARCHAR(200),
    financials_subcategory                  VARCHAR(200),
    financials_category                     VARCHAR(200),
    operations_subcategory                  VARCHAR(200),
    Operations_Category                     VARCHAR(200),
    Cash_subcategory                        VARCHAR(200),
    Cash_Category                           VARCHAR(200),    
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_kl_account_map PRIMARY KEY (hacctmap) 
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.kl_account_map;