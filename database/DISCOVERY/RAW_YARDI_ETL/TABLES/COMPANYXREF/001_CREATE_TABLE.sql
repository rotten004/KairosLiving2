


    /*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_ETL.COMPANYXREF;

CREATE OR REPLACE TABLE raw_yardi_ETL.COMPANYXREF
(
    HMY                 NUMBER (18,0),
    HCOMPANY            NUMBER (18,0),
    HPROPERTY           NUMBER (18,0),
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP
 
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_ETL.COMPANYXREF;
