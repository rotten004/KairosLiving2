/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_attributename;
CREATE OR REPLACE TABLE raw_yardi_etl.attributename
(
    hmy                                     NUMBER(18,0)       NOT NULL,
    sname                                   VARCHAR(80),
    ifiletype                               NUMBER(18,0),
    ssubgroup                               VARCHAR(20),    
    brequired                               NUMBER(18,0),
    trowversion                             BINARY,
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_attributename PRIMARY KEY (hmy)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.attributename;