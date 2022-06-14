/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_tenantaging_prepay;

CREATE OR REPLACE TABLE raw_yardi_etl.tenantaging_prepay
(
    hmy                                     NUMBER(18,0)       NOT NULL,
    hdetail                                 NUMBER(18,0),
    hproperty                               NUMBER(18,0),
    hperson                                 NUMBER(18,0),
    haracct                                 NUMBER(18,0),
    dtperiod                                DATE,
    camount                                 NUMBER(18,2),
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_tenantaging_prepay PRIMARY KEY (hmy)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.tenantaging_prepay;