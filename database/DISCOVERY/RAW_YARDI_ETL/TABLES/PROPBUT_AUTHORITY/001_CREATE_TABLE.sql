/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_propbut_authority;

CREATE OR REPLACE TABLE raw_yardi_etl.propbut_authority
(
    hmy                                     NUMBER (18,0),
    hcode                                   NUMBER (18,0),
    scode                                   VARCHAR(12),
    sname                                   VARCHAR(30),
    Source                                  VARCHAR(50),   
    Authority                               VARCHAR(50),   
    Authority_Name                          VARCHAR(200),   
    Requirement                             VARCHAR(50),   
    Requirement_Details                     VARCHAR(200),   
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_propbut_authority PRIMARY KEY (hmy)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.propbut_authority;