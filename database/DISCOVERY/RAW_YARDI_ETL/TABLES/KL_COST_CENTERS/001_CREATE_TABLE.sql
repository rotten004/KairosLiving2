/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_kl_cost_centers;

CREATE OR REPLACE TABLE raw_yardi_etl.kl_cost_centers
(
    hcostcenter                             NUMBER (18,0),
    cost_center                             VARCHAR(200),
    description                             VARCHAR(200),
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_kl_cost_centers PRIMARY KEY (hcostcenter)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.kl_cost_centers;