/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_tenantaging_charge;

CREATE OR REPLACE TABLE raw_yardi_etl.tenantaging_charge
(
    hmy                                     NUMBER(18,0)       NOT NULL,
    hcharge                                 NUMBER(18,0),
    hproperty                               NUMBER(18,0),
    hperson                                 NUMBER(18,0),
    hchargecode                             NUMBER(18,0),
    haracct                                 NUMBER(18,0),
    dtperiod                                DATE,
    dtchargedate                            DATE,
    camountowed                             NUMBER(18,2),
    iagingdays                              NUMBER(18,0),
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_enantaging_charge PRIMARY KEY (hmy)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.tenantaging_charge;