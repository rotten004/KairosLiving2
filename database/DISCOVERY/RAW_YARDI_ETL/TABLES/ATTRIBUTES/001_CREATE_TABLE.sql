/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_attributes;
CREATE OR REPLACE TABLE raw_yardi_etl.attributes
(
    hmy                                     NUMBER (18,0),
    hprop                                   NUMBER (18,0),
    scode                                   VARCHAR(8),
    spropname                               VARCHAR(255),
    subgroup1                               VARCHAR(80),
    subgroup2                               VARCHAR(80),
    subgroup3                               VARCHAR(80),
    subgroup4                               VARCHAR(80),
    subgroup5                               VARCHAR(80),
    subgroup6                               VARCHAR(80),
    hforeigndb                              NUMBER (18,0),
    sextreference                           VARCHAR(255),
    hcopyfrom                               NUMBER (18,0),
    trowversion                             BIGINT,
    subgroup7                               VARCHAR(80),
    subgroup8                               VARCHAR(80),
    subgroup9                               VARCHAR(80),
    subgroup10                              VARCHAR(80),
    subgroup11                              VARCHAR(80),
    subgroup12                              VARCHAR(80),
    subgroup13                              VARCHAR(80),
    subgroup14                              VARCHAR(80),
    subgroup15                              VARCHAR(80),
    subgroup                                VARCHAR(80),
    subgroup16                              VARCHAR(80),
    subgroup17                              VARCHAR(80),
    subgroup18                              VARCHAR(80),
    subgroup19                              VARCHAR(80),
    subgroup20                              VARCHAR(80),
    subgroup21                              VARCHAR(80),
    subgroup22                              VARCHAR(80),
    subgroup23                              VARCHAR(80),
    subgroup24                              VARCHAR(80),
    subgroup25                              VARCHAR(80),
    subgroup26                              VARCHAR(80),
    subgroup27                              VARCHAR(80),
    subgroup28                              VARCHAR(80),
    subgroup29                              VARCHAR(80),    
    etl_inserted_by                         VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                        TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT pk_attributes PRIMARY KEY (hmy)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.attributes;