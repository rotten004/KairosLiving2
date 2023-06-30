
/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.BANKXREF;

CREATE OR REPLACE TABLE raw_yardi_etl.BANKXREF
(
    HACCT NUMBER (18,0),
    HPPTY NUMBER (18,0),
    HBAIDX NUMBER (18,0),
    cFundMin NUMBER (16,2),
    hARTransit NUMBER (18,0),
    hAPTransit NUMBER (18,0),
    hPerson NUMBER (18,0),
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP
 
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.BANKXREF;
