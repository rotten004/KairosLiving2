/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_listprop2;

CREATE OR REPLACE TABLE raw_yardi_etl.listprop2
(
    hproperty                               NUMBER (18,0),
    hproplist                               NUMBER (18,0),
    dpercent                                NUMBER (21,6),
    iLevel                                  NUMBER (18, 0),
    iType                                 NUMBER (18, 0),
    trowversion                             BIGINT,
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP
 
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.listprop2;